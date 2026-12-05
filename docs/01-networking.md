# 01 - Networking

## Problem
I needed a secure network foundation for the project. The k3s server must be
reachable from the internet, but the database must not.

## Decisions
- **Two availability zones:** I use two availability zones because RDS requires it.
  It is also more resilient: if one AZ goes down, the other still works.
- **Database in private subnets:** I put the database in private subnets because it
  should not have internet access. Only the EC2 server can connect to it.
- **No NAT Gateway:** I chose not to use a NAT Gateway because it costs too much for
  a learning project. I will add it in production.

## How it works
I created a VPC with two public and two private subnets. The public subnets use a
route table with a 0.0.0.0/0 route to the Internet Gateway. The private subnets use
a separate route table with only the local route. The EC2 server is in a public
subnet, and RDS is in the private subnets.

## Verification
- I connected to the EC2 server over SSH.
- On the server, I tested outbound traffic with `curl https://github.com`.
- From EC2, I connected to RDS with `psql` - it worked.
- From my PC, `Test-NetConnection` to RDS on port 5432 returned `False`.

## What broke
After restarting VS Code, the `AWS_PROFILE` variable was gone, and Terraform used
my second AWS account. I almost created all resources in the wrong account.
I fixed it with `setx AWS_PROFILE personal`, and now I always run
`aws sts get-caller-identity` before `apply`.
