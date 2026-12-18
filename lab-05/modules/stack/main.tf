terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

locals {
  database_url = "postgresql://catshop:${var.db_password}@${var.env}-db:5432/catshop"

  digest = split("@", var.image)[1]
}

resource "docker_network" "env" {
  name = "${var.env}-net"
}

resource "docker_volume" "pgdata" {
  name = "${var.env}-pgdata"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "db" {
  name    = "${var.env}-db"
  image   = docker_image.postgres.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.env.name
  }

  volumes {
    volume_name    = docker_volume.pgdata.name
    container_path = "/var/lib/postgresql/data"
  }

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD=${var.db_password}",
  ]

  healthcheck {
    test     = ["CMD-SHELL", "pg_isready -U catshop -d catshop"]
    interval = "5s"
    timeout  = "3s"
    retries  = 10
  }
}

resource "docker_container" "app" {
  count = var.replicas

  name     = "${var.env}-app-${count.index}"
  hostname = "${var.env}-app-${count.index}"
  image    = docker_image.app.image_id
  restart  = "unless-stopped"

  networks_advanced {
    name = docker_network.env.name
  }

  env = [
    "APP_ENV=${var.env}",
    "INSTANCE_ID=${var.env}-app-${count.index}",
    "IMAGE_DIGEST=${local.digest}",
    "LOG_LEVEL=${var.log_level}",
    "CAT_GREETING=${var.cat_greeting}",
    "CATS_PER_PAGE=${var.cats_per_page}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=${local.database_url}",
  ]

  healthcheck {
    test     = ["CMD", "python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health', timeout=2)"]
    interval = "5s"
    timeout  = "3s"
    retries  = 3
  }
  wait         = true
  wait_timeout = 90

  depends_on = [docker_container.db]
}

resource "docker_container" "proxy" {
  name    = "${var.env}-proxy"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.env.name
  }

  networks_advanced {
    name = var.edge_network
  }

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      copies = docker_container.app[*].name
      port   = 8080
    })
  }

  lifecycle {
    replace_triggered_by = [docker_container.app]
  }
}
