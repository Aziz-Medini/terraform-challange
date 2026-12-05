# Challenge Terraform – Remote Backend S3

Bonus examen TP. Équipe de 4 membres, chacun écrit un module et déploie la stack dans son propre état S3.

## Répartition

| Membre | Module | Ressources (schéma TP1) |
|---|---|---|
| 1 | `modules/vpc` + `bootstrap/` + dépôt | G1 VPC 10.0.0.0/16 |
| 2 | `modules/network` | G2 Subnet 10.0.1.0/24, G3 IGW, G4 Route Table |
| 3 | `modules/security` | G5 Security Group (80, 22) |
| 4 | `modules/compute` + relecture | G6 EC2 Ubuntu t3.micro |

## Structure

```
bootstrap/        # crée le bucket S3 (état local, exécuté une fois)
modules/          # un module par membre
envs/membreN/     # backend.tf + main.tf de chaque membre (key S3 différente)
```

## 1. Créer le bucket (membre 1)

```bash
cd bootstrap
terraform init
terraform apply -var="bucket_name=tfstate-NOM-UNIQUE-2026"
```

Reporter ensuite le même nom de bucket dans `envs/membreN/backend.tf`.

## 2. Déployer (chaque membre)

```bash
cd envs/membreN        # modifier la key dans backend.tf : challenge/membreN/terraform.tfstate
terraform init         # doit afficher: Successfully configured the backend "s3"
terraform plan
terraform apply
```

Pour créer `envs/membreN`, copier `envs/membre1` et changer :
- `key` dans `backend.tf`
- `default` de la variable `membre` dans `main.tf`

## 3. Règles Git

- Une branche par membre, Pull Request relue par le membre 4.
- Ne jamais pousser `.tfstate`, `.terraform/` ni les credentials AWS.
- Chaque membre fait ses propres commits et sa propre vidéo de démonstration.

## 4. Après la démo

```bash
terraform destroy
```
