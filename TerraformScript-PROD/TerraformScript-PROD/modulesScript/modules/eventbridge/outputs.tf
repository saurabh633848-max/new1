# output "eventbridge_rule_arn" {
#   value = aws_cloudwatch_event_rule.this.arn
# }

output "schedule_group_name" {
  value = aws_scheduler_schedule_group.this.name
}

# output "scheduler_role_arn" {
#   value = aws_iam_role.scheduler_role.arn
# }

output "eks_policy_arn" {
  value = aws_iam_policy.eks_scheduler_policy.arn
}


output "rule_arns" {
  value = {
    for k, v in aws_cloudwatch_event_rule.this :
    k => v.arn
  }
}

output "rule_names" {
  value = {
    for k, v in aws_cloudwatch_event_rule.this :
    k => v.name
  }
}
