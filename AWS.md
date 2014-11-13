Notes:

- The in/out-bound rules for security group can refer to other security groups IDs (instead of a CIDR ranges). This is useful for RDS machines which want to allow all EC2 instances (that have the same security group) to be able to connect to them. See http://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Overview.RDSSecurityGroups.html