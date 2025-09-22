# O valor não vai vir por default vai ser referenciado ao rodar a pipeline
variable "aws_key_pub" {
  description = "Chave pública para a máquina da AWS"
  type        = string
}

variable "azure_key_pub" {
  description = "Chave pública para a máquina da Azure"
  type        = string
}