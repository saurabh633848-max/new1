variable "bucket_names" {
  type = list(string)
}


output "bucket_ids" {
  value = {
    for k, v in aws_s3_bucket.buckets :
    k => v.id
  }
}


