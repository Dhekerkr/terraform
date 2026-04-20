resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "this" {
  bucket = "${var.project_name}-${random_id.suffix.hex}"

  tags = {
    Name = "${var.project_name}-bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  bucket = aws_s3_bucket.this.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

locals {
  files = fileset(var.source_dir, "**")
}

resource "aws_s3_object" "src_files" {
  for_each = { for f in local.files : f => f if !endswith(f, "/") }

  bucket = aws_s3_bucket.this.id
  key    = each.value
  source = "${var.source_dir}/${each.value}"
  etag   = filemd5("${var.source_dir}/${each.value}")
}
