
```bash
terraform init
terraform apply -auto-approve
```

```
make build tag push
```

```
terraform apply -auto-approve
```

```
aws lambda invoke --function-name container-lambda response.json
cat response.json
```
