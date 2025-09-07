REPO_URI = $(shell terraform output -raw ecr_repository_url)

build:
	docker build -t lambda-app .

tag:
	docker tag lambda-app:latest $(REPO_URI):latest

push:
	aws ecr get-login-password --region ap-northeast-1 | \
	docker login --username AWS --password-stdin $(REPO_URI)
	docker push $(REPO_URI):latest
