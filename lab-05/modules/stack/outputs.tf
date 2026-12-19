output "copies" {
  value = docker_container.app[*].name
}
