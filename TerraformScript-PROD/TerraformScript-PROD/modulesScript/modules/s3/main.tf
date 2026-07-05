resource "aws_s3_bucket" "buckets" {
  for_each = toset(var.bucket_names)
 
  bucket = each.value
 
  tags = {
    Name          = each.value
  }
}
 
resource "aws_s3_bucket_versioning" "bucket" {
  for_each = toset(var.bucket_names)
 
  bucket = aws_s3_bucket.buckets[each.key].id
 
  versioning_configuration {
    status = "Enabled"
  }
}

############################################
# Block Public Access
############################################