# variable "lambda_artifact" {
#   type = string
# }

variable "private_subnet_ids" {
  type = list(string)
}

variable "lambda_sg_id" {
  type = string
}

variable "lambdas" {
  type = map(object({
    function_name = string
    handler       = string
    memory_size   = number
    timeout       = number
    environment_variables = map(string)
    s3_bucket     = string
    s3_folder    = string

  }))
}

variable "tags" {
  type = map(string)
}

# variable "function_name" {
#   type = string
# }

# variable "lambda_handler" {
#   type = string
# }

# variable "lambda_runtime" {
#   type = string
# }

# variable "memory_size" {
#   type = number
# }

# variable "timeout" {
#   type = number
# }

# variable environment_variables {
#   type = map(string)
# }

# variable "vpc_id" {
#   type = string
# }

# variable "lambda_zip_path" {
#   type = string
# }