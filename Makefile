.PHONY: test run cluster deploy argocd lint
test:
	cd app && python -m pytest -q
lint:
	cd app && ruff check .
run:
	cd app && uvicorn main:app --reload --port 8000
cluster:
	cd terraform && terraform init && terraform apply
deploy:
	helm upgrade --install devops-platform helm/devops-platform --namespace devops-platform --create-namespace
argocd:
	kubectl apply -f k8s/argocd/application.yaml
