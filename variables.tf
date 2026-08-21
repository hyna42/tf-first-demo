variable "environments" {
  type = set(string)
  default = ["dev","staging","prod"]
  description = "Environment map"
}
