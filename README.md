# TASP DevOps Lab Project

Навчальний проєкт до практичних завдань 1–8 (ТАСП): Docker, DockerHub, Jenkins,
Git/GitHub (SSH), HAProxy, Ansible ad-hoc та playbooks.

## Структура

| Шлях | Призначення |
| --- | --- |
| `index.html` | Сторінка, яку Jenkins забирає з GitHub і розгортає на бекендах |
| `app/` | Dockerfile власного образу `kolia2975/tasp-devops-webapp` (завдання 5) |
| `jenkins/Jenkinsfile` | Pipeline для Jenkins (клонування по SSH + деплой на lab-vm1/lab-vm2) |
| `ansible/` | Інвентар, ad-hoc демо та playbook-и (завдання 7, 8) |
| `haproxy/haproxy.cfg` | Конфігурація HAProxy для балансування lab-vm1 + lab-vm2 (завдання 6) |

## Топологія

| Віртуалка | Роль |
| --- | --- |
| `lab-control` | Ansible control node, Jenkins (Docker), HAProxy (Docker), Git-репозиторії, clone з GitHub по SSH |
| `lab-vm1` | Docker-хост: DockerHub-контейнери, власний образ, бекенд №1, Ansible managed host |
| `lab-vm2` | Docker-хост: DockerHub-контейнери, бекенд №2, Ansible managed host |

Детальні інструкції запуску та демонстрації — у `README.md` на робочій станції
(`/home/claude/lab-devops/README.md`).
