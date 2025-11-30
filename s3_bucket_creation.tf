
# Create S3 bucket with versioning and encryption
resource "aws_s3_bucket" "novamart" {
  bucket_prefix = "novamart-sales"
  force_destroy = true

  tags = local.common_tags
}

# Configure versioning for the S3 bucket
resource "aws_s3_bucket_versioning" "novamart_versioning" {
  bucket = aws_s3_bucket.novamart.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Configure server-side encryption for the S3 bucket
resource "aws_s3_bucket_server_side_encryption_configuration" "novamart_encryption" {
  bucket = aws_s3_bucket.novamart.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Block public access to the bucket
resource "aws_s3_bucket_public_access_block" "novamart_pab" {
  bucket = aws_s3_bucket.novamart.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
