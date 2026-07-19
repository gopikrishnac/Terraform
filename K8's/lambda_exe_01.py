 aws lambda update-function-code \
   --function-name datacenter-copyfunction \
   --zip-file fileb:///root/lambda-function.zip

   aws lambda get-function \
  --function-name datacenter-copyfunction


  aws s3 cp /root/sample.zip s3://datacenter-public-14138/

  aws dynamodb scan --table-name datacenter-S3CopyLogs

  aws logs tail /aws/lambda/datacenter-copyfunction --follow