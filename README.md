# FIH Demo 29.3.27-deepseek.1

Farbod Infrastructure Hub demo with synthetic inventory and the local model `deepseek-r1:1.5b` served by Ollama. This edition uses web port `8459` and its own database, backups, and model cache.

## GitHub Codespaces

1. Select **Code → Codespaces → Create codespace on main**.
2. The startup command extracts the release and starts the services. The first run downloads the Docker images and model. If startup reports an error, run `bash start-demo.sh` from the repository root.
3. In the **Ports** tab, open port `8459`. To get the initial password for the `admin` account, run this command in the Codespace terminal.

   ```bash
   bash FIH_Demo_29.3.27-deepseek.1_Codespaces/.devcontainer/password.sh
   ```

4. In FIH, select **Administration → Ollama Settings → Test saved connection**. Ask Copilot `What is the installed memory of DEMO-SRV-001?` and check its answer in Asset Manager.

Stop and start the same Codespace to reuse the database and model cache. The application connects to Ollama internally on port `11434`.

## Local Docker Desktop

Download and extract [the release ZIP](FIH_Demo_29.3.27-deepseek.1_Codespaces.zip). With Docker Desktop running on your Mac, run `bash RUN_MAC.command` from the extracted directory and open `http://localhost:8459`. The archive includes a Persian walkthrough in `README_CODESPACES_FA.md`.
