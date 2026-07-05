# output "api_gateway" {
#   value = module.api_gateway
# }
# output "dynamodb" {
#   value = module.dynamodb
# }
# output "ec2" {
#   value = module.ec2
# }
# output "eks" {
#   value = module.eks
# }
# output "lambda" {
#   value = module.lambda
# }
# output "nlb" {
#   value = module.nlb
# }
# output "rds" {
#   value = module.rds
# }
# output "sns" {
#   value = module.sns
# }
# output "sqs" {
#   value = module.sqs
# }


################################################################################
########################################
# output "lambda_arns" {
#   description = "Map of Lambda ARNs"
#   value = {
#     for key, lambda in aws_lambda_function.this :
#     key => lambda.arn
#   }
# }

# output "lambda_names" {
#   description = "Map of Lambda function names"
#   value = {
#     for key, lambda in aws_lambda_function.this :
#     key => lambda.function_name
#   }
# }

output "lambda_arns" {
  value = module.lambda.lambda_arns
}

output "lambda_names" {
  value = module.lambda.lambda_names
}
########################################
# EventBridge Rule Outputs
########################################
# output "eventbridge_rule_arns" {
#   description = "Map of EventBridge Rule ARNs"
#   value = {
#     for key, rule in aws_cloudwatch_event_rule.this :
#     key => rule.arn
#   }
# }

# output "eventbridge_rule_names" {
#   description = "Map of EventBridge Rule names"
#   value = {
#     for key, rule in aws_cloudwatch_event_rule.this :
#     key => rule.name
#   }
# }

########################################
# Scheduler Outputs
########################################
# output "scheduler_group_name" {
#   description = "EventBridge Scheduler group name"
#   value       = aws_scheduler_schedule_group.this.name
# }

# output "scheduler_role_arn" {
#   description = "ARN of Scheduler execution role"
#   value       = aws_iam_role.scheduler_role.arn
# }

########################################
# IAM Outputs
########################################
# output "eks_scheduler_policy_arn" {
#   description = "IAM policy ARN for EKS Pod Scheduler access"
#   value       = aws_iam_policy.eks_scheduler_policy.arn
# }
