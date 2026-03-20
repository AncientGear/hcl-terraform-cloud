variable "bucket_name" {
  description = "Bucket name"
  type = string
}

variable "tags" {
  description = "bucket tags"
  type = map(string)
}
