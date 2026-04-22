Java Application Software Upgrade – Proof of Concept
 
Overview
 
This Proof of Concept (PoC) demonstrates a safe, repeatable software upgrade process for a Java-based application running on Tomcat, with special focus on preserving client-specific configuration during upgrades.
 
The PoC automates:
- Environment readiness checks (Precheck)
- Intelligent configuration merge (Old client config + New defaults)
- Application upgrade execution
- Post-upgrade validation
 
The goal is to reduce manual effort and upgrade risk, especially around client configurations that are traditionally migrated by hand.
 
Problem Statement
 
In real customer environments:
- Clients have years of accumulated configuration
- Configuration controls business behavior, performance, integrations, and security
- Missing even one parameter can cause functional regression
 
Today, teams often:
- Manually diff old and new configs
- Re-apply settings line-by-line
- Validate behavior through trial and error
 
This process is:
- Time-consuming
- Error-prone
- Difficult to scale across many clients
 
PoC Objective
 
This PoC proves that:
 
1. A Java application upgrade can be structured and automated
2. Client configuration can be preserved and merged safely
3. The upgrade can be validated objectively
4. The entire process can be triggered with a single command
 
Scope (Intentional Simplifications)
 
- Linux-based system
- Java application deployed as a WAR on Tomcat
- Configuration stored as YAML
- One application, one environment
 
Out of scope for this PoC:
- Windows support
- Multiple app instances
- Production-grade error handling
 
High-Level Upgrade Flow
 
Precheck
  -> Config Merge
  -> Stop Application
  -> Backup
  -> Deploy New Version
  -> Apply Merged Config
  -> Start Application
  -> Postcheck
 
Directory Structure
 
poc-upgrade/
|-- run.sh
|-- script/
    |-- precheck.sh
    |-- merge_config.py
    |-- upgrade.sh
    |-- postcheck.sh
|-- input/
|   |-- client_old.yaml
|   |-- defaults_new.yaml
|-- output/
|   |-- merged.yaml
|   |-- precheck.json
|   |-- postcheck.json
|-- app_new.war
 
Entry Point
 
The entire upgrade process is triggered using:
 
./run.sh
 
If any step fails, the upgrade stops immediately.
 
Step 1: Precheck
 
Purpose:
Ensure the environment is ready for upgrade.
 
Validations performed:
- Java availability and version
- Tomcat service status
- Basic disk availability
 
Output:
- Console output
- output/precheck.json
 
Step 2: Configuration Merge
 
Purpose:
Preserve all client-specific configuration while introducing new defaults from the upgraded product.
 
Inputs:
- client_old.yaml (existing client configuration)
- defaults_new.yaml (new product defaults)
 
Merge Rules:
- Client values override defaults
- No new keys are invented
- Deprecated or invalid keys are flagged
- Output must be valid YAML
 
Output:
- output/merged.yaml
 
Step 3: Upgrade Execution
 
Actions performed:
1. Stop Tomcat
2. Backup existing application
3. Deploy new WAR file
4. Apply merged configuration
5. Start Tomcat
 
Step 4: Postcheck
 
Purpose:
Verify that the upgrade was successful.
 
Checks performed:
- Tomcat service is running
- Application health endpoint responds
- Application version endpoint confirms new version
 
Output:
- Console output
- output/postcheck.json
 
Rollback Strategy
 
Although rollback is not automatically executed in this PoC:
- The old application is backed up
- Tomcat can be stopped
- Backup can be restored
- Old version can be restarted
 
Why This PoC Reflects Real-World Java Upgrades
 
- Separates check, change, and verify phases
- Treats configuration as a first-class artifact
- Acknowledges multiple Java configuration sources
- Produces audit-friendly artifacts
 
How This Can Be Extended
 
- Support .properties and XML configurations
- Detect environment variable and JVM overrides
- Add automated rollback
- Integrate with CI/CD pipelines
- Add schema validation and deprecation mapping
 
Summary
 
This PoC demonstrates that Java application upgrades are process-driven, not simple file replacement operations. Configuration preservation is the most critical aspect of upgrades, and intelligent automation can significantly reduce time, risk, and manual effort.



To Do Checklist

**Java Application Upgrade PoC – TODO Checklist**

---

## 🔹 1. Initial Setup

* [ ] Install Docker and Docker Compose
* [ ] Install Java (JDK 11+) and Maven
* [ ] Install Python3 + PyYAML (`pip3 install pyyaml`)
* [ ] Create project folder: `poc-upgrade/`

---

## 🔹 2. Create Project Structure

* [ ] Create folders:

  * [ ] `scripts/`
  * [ ] `input/`
  * [ ] `output/`
* [ ] Create files:

  * [ ] `run.sh`
  * [ ] `docker-compose.yml`
  * [ ] `Dockerfile`
  * [ ] `scripts/precheck.sh`
  * [ ] `scripts/merge_config.py`
  * [ ] `scripts/upgrade.sh`
  * [ ] `scripts/postcheck.sh`

---

## 🔹 3. Add Dummy Input Configs

* [ ] Create `input/client_old.yaml`
* [ ] Create `input/defaults_new.yaml`
* [ ] Ensure both have overlapping + new keys for testing merge

---

## 🔹 4. Implement Config Merge Logic

* [ ] Load old + new YAML
* [ ] Apply merge rules:

  * [ ] Client config overrides defaults
  * [ ] Preserve only valid keys from new config
* [ ] Output to `output/merged.yaml`
* [ ] Add debug logs for file paths

---

## 🔹 5. Setup Dockerized Tomcat

* [ ] Create Dockerfile using Tomcat base image
* [ ] Remove default webapps
* [ ] Copy `app_new.war` into container
* [ ] Create `/config` directory inside container
* [ ] Expose port 8080

---

## 🔹 6. Configure Docker Compose

* [ ] Define `app` service
* [ ] Map port `8080:8080`
* [ ] Mount `./output` → `/config`
* [ ] Set container name (e.g., `poc-tomcat`)

---

## 🔹 7. Create Upgrade Scripts

### Precheck

* [ ] Validate Docker is running
* [ ] Output `precheck.json`

### Upgrade

* [ ] Stop container
* [ ] Backup existing WAR (optional)
* [ ] Rebuild container with new WAR
* [ ] Start container
* [ ] Copy merged config into container

### Postcheck

* [ ] Call `http://localhost:8080`
* [ ] Validate response
* [ ] Output `postcheck.json`

---

## 🔹 8. Create Main Runner

* [ ] `run.sh` should:

  * [ ] Run precheck
  * [ ] Run config merge
  * [ ] Run upgrade
  * [ ] Run postcheck
* [ ] Enable fail-fast (`set -e`)

---

## 🔹 9. Add Dummy WAR (Initial Test)

* [ ] Create placeholder:

  ```bash
  echo "dummy app" > app_new.war
  ```

---

## 🔹 10. First Execution

* [ ] Run:

  ```bash
  docker-compose up -d --build
  ```
* [ ] Execute:

  ```bash
  ./run.sh
  ```
* [ ] Verify:

  * [ ] `output/merged.yaml`
  * [ ] `output/precheck.json`
  * [ ] `output/postcheck.json`

---

## 🔹 11. Replace Dummy WAR with Real Java App

* [ ] Create Spring Boot WAR project
* [ ] Add endpoints:

  * [ ] `/` → health
  * [ ] `/version` → app version
  * [ ] `/feature` → reads config
* [ ] Build WAR using Maven
* [ ] Replace `app_new.war`

---

## 🔹 12. Simulate Upgrade (v1 → v2)

* [ ] Change version endpoint (`v1` → `v2`)
* [ ] Modify config structure or defaults
* [ ] Rebuild WAR
* [ ] Run upgrade again

---

## 🔹 13. Improve Postcheck

* [ ] Validate:

  * [ ] App is reachable
  * [ ] Version updated
  * [ ] Config behavior is correct

---

## 🔹 14. Add Realism (Optional Enhancements)

* [ ] Detect deprecated config keys
* [ ] Add config validation
* [ ] Add rollback script
* [ ] Add logging/audit output
* [ ] Add health endpoint (`/actuator/health`)
* [ ] Add environment profiles

---

## 🔹 15. Future Extensions

* [ ] Support `.properties` and XML configs
* [ ] Add CI/CD integration
* [ ] Add Kubernetes deployment
* [ ] Implement blue-green deployment
* [ ] Add automated rollback on failure

---

## ✅ Final Goal

* [ ] One-command upgrade (`./run.sh`)
* [ ] Config safely merged
* [ ] Application upgraded
* [ ] Behavior validated
* [ ] Outputs generated for audit

---

**Outcome:**
A realistic, repeatable Java upgrade pipeline that mimics real-world product behavior and reduces manual risk.
