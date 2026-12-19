resource "docker_network" "env" {
  name = "${var.name}-net"
}

resource "docker_volume" "pgdata" {
  name = "${var.name}-pgdata"
}

resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "db" {
  name    = "${var.name}-db"
  image   = docker_image.postgres.image_id
  restart = "unless-stopped"

  env = [
    "POSTGRES_USER=catshop",
    "POSTGRES_DB=catshop",
    "POSTGRES_PASSWORD=${var.db_password}",
  ]

  volumes {
    volume_name    = docker_volume.pgdata.name
    container_path = "/var/lib/postgresql/data"
  }

  networks_advanced {
    name = docker_network.env.id
  }
}

resource "docker_container" "app" {
  count    = var.copies
  name     = "${var.name}-app-${count.index}"
  hostname = "${var.name}-app-${count.index}"
  image    = docker_image.app.image_id
  restart  = "unless-stopped"

  env = [
    "APP_ENV=${var.name}",
    "LOG_LEVEL=${var.log_level}",
    "CAT_GREETING=${var.cat_greeting}",
    "CATS_PER_PAGE=${var.cats_per_page}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=postgresql://catshop:${var.db_password}@${docker_container.db.name}:5432/catshop",
    "GIT_SHA=${var.git_sha}",
    "IMAGE_DIGEST=${var.image}",
  ]

  networks_advanced {
    name = docker_network.env.id
  }
}

resource "docker_container" "proxy" {
  name    = "${var.name}-proxy"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", { backends = docker_container.app[*].name })
  }

  networks_advanced {
    name = docker_network.env.id
  }

  networks_advanced {
    name = var.edge_network
  }
}
