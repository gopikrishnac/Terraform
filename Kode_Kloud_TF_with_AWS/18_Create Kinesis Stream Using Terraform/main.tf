resource "aws_kinesis_stream" "xfusion-stream" {
  name             = "xfusion-stream"
  shard_count      = 1
  retention_period = 48
  stream_mode_details {
    stream_mode = "PROVISIONED"
  }
}