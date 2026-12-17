provider "aws" {
    region = var.aws_region
}

variable "aws_region" {
    default = "eu-north-1"
}

variable "bucket_name" {
    default = "nadim-terraform-practice-2026"
}

resource "aws_s3_bucket" "practice_bucket" {
    bucket = var.bucket_name
}

output "bucket_arn" {
    value = aws_s3_bucket.practice_bucket.arn
}
