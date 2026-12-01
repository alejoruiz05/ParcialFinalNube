
variable "aws_region" {
  description = "Region de AWS"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "parcial-final-nube"
}

variable "github_repository" {
  description = "Repositorio de GitHub"
  type        = string
  default     = "alejoruiz05/ParcialFinalNube"
}

variable "github_branch" {
  description = "Rama principal de GitHub"
  type        = string
  default     = "main"
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t3.medium"
}

variable "enable_service" {
  description = "Habilitar el servicio ECS"
  type        = bool
  default     = false
}

variable "initial_image_tag" {
  description = "Etiqueta inicial de la imagen Docker"
  type        = string
  default     = "initial"
}
