resource "aws_iam_policy" "policy" {
  name        = "iampolicy_rose"
  path        = "/"
  description = "Read only access for ec2"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
  "Version" : "2012-10-17",
  "Statement" : [
    {
      "Effect" : "Allow",
      "Action" : [
        "ec2:Describe*",
        "ec2:GetSecurityGroupsForVpc"
      ],
      "Resource" : "*"
    },
    {
      "Effect" : "Allow",
      "Action" : "elasticloadbalancing:Describe*",
      "Resource" : "*"
    },
    {
      "Effect" : "Allow",
      "Action" : [
        "cloudwatch:ListMetrics",
        "cloudwatch:GetMetricStatistics",
        "cloudwatch:Describe*"
      ],
      "Resource" : "*"
    },
    {
      "Effect" : "Allow",
      "Action" : "autoscaling:Describe*",
      "Resource" : "*"
    },
    {
        "Effect" : "Allow",
        "Action" : [
          "ec2:DescribeImages"
        ],
        "Resource" : "*"
    },
    {
        "Effect" : "Allow",
        "Action" : [
          "ec2:DescribeSnapshots"
        ],
        "Resource" : "*"
    }
  ]
})
}