# Uptown Kubernetes Wrapper

Chart Wrapper per la dipendenza `uptown`.

Il wrapper non modifica il chart applicativo: lo dichiara come dipendenza,
genera le ConfigMap esterne dai file sotto `files/` e imposta il chart figlio
in `configSource.mode=external`.

Contenuto atteso del repository wrapper:

```text
Chart.yaml
README.md
uptown-helm-bootstrap.sh
templates/
files/
values.yaml
```

Flusso base:

1. Eseguire `./uptown-helm-bootstrap.sh`
2. Rinominare `config/` in `files/`
3. Rinominare `values-template.yaml` in `values.yaml`
4. Personalizzare `files/` e `values.yaml`

Configurare nel file `.env` l'accesso al repository Helm di release:

```sh
HELM_REPO_NAME=ressuite-helm-nexus
HELM_REPO_URL=https://nexus.aws.res-it.com/repository/helm-release/
HELM_REPO_USERNAME=<utente>
HELM_REPO_PASSWORD=<password>
```

Il file `.env` è utilizzato dallo script di bootstrap e non deve essere
versionato con credenziali reali.

Lo script:

- scarica/aggiorna la dipendenza Helm `uptown`
- estrae i file standard in `config/`
- genera `values-template.yaml` con la configurazione del subchart sotto `uptown:`
- forza il wiring per l'uso delle ConfigMap esterne del wrapper

Struttura attesa di `files/`:

```text
files/
  UpTown_ConnectionsConfigurationFile.xml
  adm/
    UpTownADM_Log4j.properties
    UpTownADM_option.properties
    UpTownADM_SearchParameters.xml
  ev/
    UpTown_Log4j.properties
    UpTown_LogConfig.properties
    UpTown_option.properties
  task/
    application.properties
    CTMConn.properties
    FTPP2P.properties
    ldap.properties
    log4j.properties
    ressuite.lic
    schmonconfig.dtd
    StandardSQLCodes.xml
    UpTown_Full_schmonconfig.xml
```
