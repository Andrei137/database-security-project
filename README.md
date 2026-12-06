# SDB Project

## Environment configuration

Before running the project, configure the environment variables in the `.env` file.

### Oracle Container Registry credentials

These credentials are required to authenticate with the Oracle Container Registry and pull the Oracle Database Enterprise Edition image.

**`ORACLE_REGISTRY_USERNAME`**

Use your University of Bucharest account (`@s.unibuc.ro`).

**`ORACLE_REGISTRY_TOKEN`**

1. Open [Oracle Container Registry](https://container-registry.oracle.com).
2. Sign in using your University of Bucharest account (`@s.unibuc.ro`).
3. Navigate to [Oracle Database Enterprise Edition](https://container-registry.oracle.com/ords/f?p=113:4:107765987545029:::4:P4_REPOSITORY,AI_REPOSITORY,AI_REPOSITORY_NAME,P4_REPOSITORY_NAME,P4_EULA_ID,P4_BUSINESS_AREA_ID:9,9,Oracle%20Database%20Enterprise%20Edition,Oracle%20Database%20Enterprise%20Edition,1,0&cs=3CfSMY1HnQzIXyy1e7yEJbJfXzKBS30Wx7VnGw3HZo3wqPWZ4j0ZSQHIhmoP8ftTRFSF0YSO9YiYK1plh4XRe0w).
4. Accept the license agreement if prompted.
5. Generate or retrieve your authentication token and use it as the value of `ORACLE_REGISTRY_TOKEN`.

### Database credentials

Choose your own values for the following variables:

| Variable | Description |
|---|---|
| `ORACLE_DB_PASSWORD` | Password for the Oracle database administrative account (`SYS`/`SYSTEM`), used during database initialization. |
| `ORACLE_USER_NAME` | Username of the database user created by the setup script. |
| `ORACLE_USER_PASSWORD` | Password for that database user. |

### Example `.env` file

```dotenv
ORACLE_REGISTRY_USERNAME=your_university_email
ORACLE_REGISTRY_TOKEN=your_oracle_registry_token
ORACLE_DB_PASSWORD=your_admin_password
ORACLE_USER_NAME=your_username
ORACLE_USER_PASSWORD=your_user_password
```
