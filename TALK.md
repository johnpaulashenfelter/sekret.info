
Started POST "/seekrits" for ::1 at 2025-09-12 19:25:29 -0400
Processing by SeekritsController#create as TURBO_STREAM
  Parameters: {"authenticity_token" => "[FILTERED]", "seekrit" => {"title" => "True confession", "content" => "I really kinda liked writing ColdFusion"}, "commit" => "Create Seekrit"}
  TRANSACTION (0.2ms)  BEGIN immediate TRANSACTION /*action='create',application='Sekret',controller='seekrits'*/
  ↳ app/controllers/seekrits_controller.rb:27:in 'block in SeekritsController#create'
  Seekrit Create (1.4ms)  INSERT INTO "seekrits" ("title", "content", "created_at", "updated_at") VALUES ('True confession', 'I really kinda liked writing ColdFusion', '2025-09-12 23:25:29.614091', '2025-09-12 23:25:29.614091') RETURNING "id" /*action='create',application='Sekret',controller='seekrits'*/
  ↳ app/controllers/seekrits_controller.rb:27:in 'block in SeekritsController#create'
  TRANSACTION (0.5ms)  COMMIT TRANSACTION /*action='create',application='Sekret',controller='seekrits'*/
  ↳ app/controllers/seekrits_controller.rb:27:in 'block in SeekritsController#create'
Redirected to http://localhost:3000/seekrits/1
Completed 302 Found in 9ms (ActiveRecord: 2.0ms (1 query, 0 cached) | GC: 0.0ms)

###

class Seekrit < ApplicationRecord
 self.filter_attributes += [:content]
end

sekret[development] 001 > Seekrit.last
  Seekrit Load (0.1ms)  SELECT "seekrits".* FROM "seekrits" ORDER BY "seekrits"."id" DESC LIMIT 1 /*application='Sekret'*/
=> 
#<Seekrit:0x0000000122524c20
 id: 4,
 title: "Test the sql",
 content: "[FILTERED]",
 created_at: "2025-09-12 23:36:37.181758000 +0000",
 updated_at: "2025-09-12 23:36:37.181758000 +0000">
sekret[development] 002 > s = _s = _
=> 
#<Seekrit:0x0000000122524c20
...
sekret[development] 003 > s
=> 
#<Seekrit:0x0000000122524c20
 id: 4,
 title: "Test the sql",
 content: "[FILTERED]",
 created_at: "2025-09-12 23:36:37.181758000 +0000",
 updated_at: "2025-09-12 23:36:37.181758000 +0000">
sekret[development] 004 > s.content
=> "sql suuuuuucks"
sekret[development] 005 > 


#### ActiveRecord::Base.logger = nil


Started POST "/seekrits" for ::1 at 2025-09-12 20:56:08 -0400
Processing by SeekritsController#create as TURBO_STREAM
  Parameters: {"authenticity_token" => "[FILTERED]", "seekrit" => {"title" => "jojojojojo", "content" => "[FILTERED]"}, "commit" => "Create Seekrit"}
Redirected to http://localhost:3000/seekrits/7
Completed 302 Found in 10ms (ActiveRecord: 2.2ms (1 query, 0 cached) | GC: 0.0ms)




# SOC 2 Controls Checklist with Control IDs

## Common Criteria (Security)

### CC1 — Control Environment
- [ ] **CC1.1**: Establish and communicate ethical values, code of conduct  
- [ ] **CC1.2**: Board or senior leadership oversight of security/compliance responsibilities  
- [ ] **CC1.3**: Define roles & responsibilities, including for information security / data protection  
- [ ] **CC1.4**: Perform background checks or other pre-employment screening  
- [ ] **CC1.5**: Provide training and competency requirements for staff in security roles  

---

### CC2 — Communication & Information
- [ ] **CC2.1**: Document policies and procedures for information security and related criteria  
- [ ] **CC2.2**: Communicate roles, responsibilities, and security policies internally  
- [ ] **CC2.3**: Communicate security expectations to vendors, contractors, and clients  
- [ ] **CC2.4**: Provide mechanisms for reporting security incidents or concerns  
- [ ] **CC2.5**: Ensure secure channels for transmitting sensitive information  

---

### CC3 — Risk Assessment
- [ ] **CC3.1**: Conduct regular risk assessments (identify threats, vulnerabilities)  
- [ ] **CC3.2**: Assess impact and likelihood of identified risks  
- [ ] **CC3.3**: Update risk assessments when significant changes occur  
- [ ] **CC3.4**: Maintain risk treatment plans and mitigation actions  
- [ ] **CC3.5**: Monitor regulatory, threat, or business landscape changes  

---

### CC4 — Monitoring Controls
- [ ] **CC4.1**: Perform ongoing monitoring of controls via logs, dashboards, or automated tools  
- [ ] **CC4.2**: Conduct periodic reviews or internal audits of controls  
- [ ] **CC4.3**: Review control performance and metrics at the management level  
- [ ] **CC4.4**: Remediate control failures or exceptions  
- [ ] **CC4.5**: Report control effectiveness to governance bodies  

---

### CC5 — Control Activities
- [ ] **CC5.1**: Maintain segregation of duties where applicable  
- [ ] **CC5.2**: Use formal approval workflows (system access, change requests, etc.)  
- [ ] **CC5.3**: Apply data validation and input controls  
- [ ] **CC5.4**: Implement encryption and secure system configurations  
- [ ] **CC5.5**: Use anti-malware, firewall, and intrusion detection/prevention controls  

---

### CC6 — Logical & Physical Access Controls
- [ ] **CC6.1**: Enforce multi-factor authentication (MFA)  
- [ ] **CC6.2**: Apply role-based access controls (RBAC) and least privilege principles  
- [ ] **CC6.3**: Implement access provisioning and de-provisioning processes  
- [ ] **CC6.4**: Enforce physical security for sensitive areas (badges, locks, logs)  
- [ ] **CC6.5**: Log and periodically review system and data access  

---

### CC7 — System Operations
- [ ] **CC7.1**: Monitor system health, availability, and performance  
- [ ] **CC7.2**: Maintain and test incident response plan  
- [ ] **CC7.3**: Perform vulnerability scanning and patch management  
- [ ] **CC7.4**: Implement backup and recovery processes  
- [ ] **CC7.5**: Plan capacity and resources to ensure stable operations  

---

### CC8 — Change Management
- [ ] **CC8.1**: Require formal change requests and approvals  
- [ ] **CC8.2**: Test changes before deployment (including rollback plans)  
- [ ] **CC8.3**: Track changes in version control and change logs  
- [ ] **CC8.4**: Separate development, testing, and production environments  
- [ ] **CC8.5**: Manage emergency changes with heightened review and post-mortems  

---

### CC9 — Risk Mitigation
- [ ] **CC9.1**: Assess, monitor, and contractually manage vendor/third-party risks  
- [ ] **CC9.2**: Maintain business continuity and disaster recovery plans  
- [ ] **CC9.3**: Apply lessons learned from security incidents to improve controls  
- [ ] **CC9.4**: Provide redundancy or failover for critical systems  
- [ ] **CC9.5**: Encrypt data at rest and in transit  

---

## Additional Trust Services Criteria (Optional)

### Availability
- [ ] **A1.1**: Monitor system uptime  
- [ ] **A1.2**: Maintain failover and disaster recovery capabilities  
- [ ] **A1.3**: Perform capacity planning  
- [ ] **A1.4**: Enforce data backup policies  
- [ ] **A1.5**: Ensure infrastructure redundancy  

---

### Confidentiality
- [ ] **C1.1**: Classify data (confidential vs. non-confidential)  
- [ ] **C1.2**: Encrypt confidential data at rest and in transit  
- [ ] **C1.3**: Restrict access to confidential data with RBAC  
- [ ] **C1.4**: Securely dispose of or de-identify confidential data  
- [ ] **C1.5**: Require NDAs with vendors and employees  

---

### Processing Integrity
- [ ] **PI1.1**: Validate inputs and handle errors  
- [ ] **PI1.2**: Perform quality assurance and testing of system processing  
- [ ] **PI1.3**: Maintain controls over data processing pipelines  
- [ ] **PI1.4**: Monitor for processing failures or anomalies  
- [ ] **PI1.5**: Ensure processing is complete, accurate, timely, and authorized  

---

### Privacy
- [ ] **P1.1**: Provide notice to data subjects on data collection, use, and disclosure  
- [ ] **P1.2**: Obtain consent where required  
- [ ] **P1.3**: Support rights of individuals (access, correction, deletion)  
- [ ] **P1.4**: Apply privacy-by-design and data minimization principles  
- [ ] **P1.5**: Securely handle, retain, and dispose of personal data  


With COSO

# SOC 2 Controls with COSO Mapping

## Common Criteria (Security)

### CC1 — Control Environment
- [ ] **CC1.1**: Establish and communicate ethical values, code of conduct _(COSO Principle 1: Commitment to integrity and ethical values)_  
- [ ] **CC1.2**: Board or senior leadership oversight of security/compliance responsibilities _(COSO Principle 2: Board independence & oversight)_  
- [ ] **CC1.3**: Define roles & responsibilities, including for information security / data protection _(COSO Principle 3: Structures, reporting lines, responsibilities)_  
- [ ] **CC1.4**: Perform background checks or other pre-employment screening _(COSO Principle 4: Commitment to competence)_  
- [ ] **CC1.5**: Provide training and competency requirements for staff in security roles _(COSO Principle 4: Commitment to competence)_  

---

### CC2 — Communication & Information
- [ ] **CC2.1**: Document policies and procedures for information security _(COSO Principle 13: Use of relevant information)_  
- [ ] **CC2.2**: Communicate roles, responsibilities, and security policies internally _(COSO Principle 14: Internal communication)_  
- [ ] **CC2.3**: Communicate security expectations to vendors, contractors, and clients _(COSO Principle 15: External communication)_  
- [ ] **CC2.4**: Provide mechanisms for reporting security incidents _(COSO Principle 14: Internal communication)_  
- [ ] **CC2.5**: Ensure secure channels for transmitting sensitive information _(COSO Principle 13: Relevant & quality information)_  

---

### CC3 — Risk Assessment
- [ ] **CC3.1**: Conduct regular risk assessments _(COSO Principle 6: Specifies suitable objectives)_  
- [ ] **CC3.2**: Assess impact and likelihood of risks _(COSO Principle 7: Identifies & analyzes risks)_  
- [ ] **CC3.3**: Update risk assessments when significant changes occur _(COSO Principle 8: Assess changes)_  
- [ ] **CC3.4**: Maintain risk treatment plans and mitigation actions _(COSO Principle 7: Risk response)_  
- [ ] **CC3.5**: Monitor regulatory, threat, or business landscape changes _(COSO Principle 9: Identifies fraud risk / Principle 8)_  

---

### CC4 — Monitoring Controls
- [ ] **CC4.1**: Perform ongoing monitoring of controls _(COSO Principle 16: Ongoing evaluations)_  
- [ ] **CC4.2**: Conduct periodic reviews or audits _(COSO Principle 16: Ongoing evaluations)_  
- [ ] **CC4.3**: Review control performance at management level _(COSO Principle 16)_  
- [ ] **CC4.4**: Remediate control failures _(COSO Principle 17: Evaluate and communicate deficiencies)_  
- [ ] **CC4.5**: Report control effectiveness to governance bodies _(COSO Principle 17)_  

---

### CC5 — Control Activities
- [ ] **CC5.1**: Maintain segregation of duties _(COSO Principle 10: Select & develop control activities)_  
- [ ] **CC5.2**: Use approval workflows for access and changes _(COSO Principle 10)_  
- [ ] **CC5.3**: Apply data validation and input controls _(COSO Principle 11: Technology controls)_  
- [ ] **CC5.4**: Implement encryption and secure configs _(COSO Principle 11)_  
- [ ] **CC5.5**: Use firewalls, IDS/IPS, anti-malware _(COSO Principle 12: Policies/procedures)_  

---

### CC6 — Logical & Physical Access
- [ ] **CC6.1**: Enforce MFA _(COSO Principle 10, 11)_  
- [ ] **CC6.2**: Apply RBAC / least privilege _(COSO Principle 10)_  
- [ ] **CC6.3**: Provision / de-provision accounts _(COSO Principle 12)_  
- [ ] **CC6.4**: Physical security for sensitive areas _(COSO Principle 10)_  
- [ ] **CC6.5**: Log and review access _(COSO Principle 16)_  

---

### CC7 — System Operations
- [ ] **CC7.1**: Monitor system health _(COSO Principle 13: Information quality)_  
- [ ] **CC7.2**: Incident response plan _(COSO Principle 12: Procedures)_  
- [ ] **CC7.3**: Vulnerability scanning & patching _(COSO Principle 11)_  
- [ ] **CC7.4**: Backup and recovery _(COSO Principle 10)_  
- [ ] **CC7.5**: Capacity/resource planning _(COSO Principle 6: Objectives)_  

---

### CC8 — Change Management
- [ ] **CC8.1**: Formal change approvals _(COSO Principle 10)_  
- [ ] **CC8.2**: Test changes with rollback plans _(COSO Principle 11)_  
- [ ] **CC8.3**: Track changes via logs/version control _(COSO Principle 12)_  
- [ ] **CC8.4**: Separate dev/test/prod environments _(COSO Principle 10)_  
- [ ] **CC8.5**: Emergency change process w/ post-mortem _(COSO Principle 17)_  

---

### CC9 — Risk Mitigation
- [ ] **CC9.1**: Vendor risk management _(COSO Principle 7 & 10)_  
- [ ] **CC9.2**: Business continuity & DR planning _(COSO Principle 10)_  
- [ ] **CC9.3**: Apply lessons learned _(COSO Principle 17)_  
- [ ] **CC9.4**: System redundancy/failover _(COSO Principle 10)_  
- [ ] **CC9.5**: Encrypt data at rest and in transit _(COSO Principle 11)_  

---

## Optional Criteria (Availability, Confidentiality, PI, Privacy)

These map similarly to **COSO Principles 6–17**, focusing on risk, control activities, info & communication, and monitoring.

### Availability (A1.x)
- [ ] **A1.1**: Monitor uptime _(COSO Principle 13)_  
- [ ] **A1.2**: Failover/DR _(COSO Principle 10)_  
- [ ] **A1.3**: Capacity planning _(COSO Principle 6)_  
- [ ] **A1.4**: Backup policies _(COSO Principle 10)_  
- [ ] **A1.5**: Infrastructure redundancy _(COSO Principle 10)_  

### Confidentiality (C1.x)
- [ ] **C1.1**: Data classification _(COSO Principle 6)_  
- [ ] **C1.2**: Encryption _(COSO Principle 11)_  
- [ ] **C1.3**: Access controls _(COSO Principle 10)_  
- [ ] **C1.4**: Secure disposal _(COSO Principle 10)_  
- [ ] **C1.5**: NDAs _(COSO Principle 2, 4)_  

### Processing Integrity (PI1.x)
- [ ] **PI1.1**: Input validation _(COSO Principle 10)_  
- [ ] **PI1.2**: QA/testing _(COSO Principle 12)_  
- [ ] **PI1.3**: Pipeline controls _(COSO Principle 11)_  
- [ ] **PI1.4**: Monitor for failures _(COSO Principle 16)_  
- [ ] **PI1.5**: Ensure completeness & accuracy _(COSO Principle 7)_  

### Privacy (P1.x)
- [ ] **P1.1**: Provide notice _(COSO Principle 14, 15)_  
- [ ] **P1.2**: Obtain consent _(COSO Principle 6)_  
- [ ] **P1.3**: Data subject rights _(COSO Principle 6, 13)_  
- [ ] **P1.4**: Privacy-by-design, minimization _(COSO Principle 7, 10)_  
- [ ] **P1.5**: Secure retention & disposal _(COSO Principle 10)_  


# COSO Principles (2013 Framework)

## Control Environment
1. **Commitment to Integrity and Ethical Values** – The organization demonstrates a commitment to integrity and ethical values.  
2. **Board Independence and Oversight** – The board of directors demonstrates independence from management and exercises oversight of internal control.  
3. **Structures, Authority, and Responsibility** – Management establishes structures, reporting lines, and appropriate authorities/responsibilities to pursue objectives.  
4. **Commitment to Competence** – The organization demonstrates a commitment to attract, develop, and retain competent individuals.  
5. **Accountability** – The organization holds individuals accountable for their internal control responsibilities.  

## Risk Assessment
6. **Specify Objectives** – The organization specifies objectives with sufficient clarity to identify and assess risks.  
7. **Identify and Analyze Risks** – The organization identifies risks to the achievement of objectives and analyzes them as a basis for risk management.  
8. **Assess Fraud Risk** – The organization considers potential fraud in assessing risks.  
9. **Identify and Analyze Change** – The organization identifies and assesses changes that could significantly impact the system of internal control.  

## Control Activities
10. **Select and Develop Control Activities** – The organization selects and develops control activities that contribute to risk mitigation.  
11. **Select and Develop General Controls over Technology** – The organization selects and develops technology general controls.  
12. **Deploy Control Activities Through Policies and Procedures** – The organization deploys control activities through established policies and procedures.  

## Information & Communication
13. **Use Relevant, Quality Information** – The organization obtains or generates and uses relevant, quality information to support internal control.  
14. **Internal Communication** – The organization internally communicates information necessary to support the functioning of internal control.  
15. **External Communication** – The organization communicates with external parties about matters affecting internal control.  

## Monitoring Activities
16. **Ongoing and Separate Evaluations** – The organization selects, develops, and performs ongoing and/or separate evaluations.  
17. **Evaluate and Communicate Deficiencies** – The organization evaluates and communicates internal control deficiencies in a timely manner.  



# SOC 2 Audit Scope Document

## 1. Purpose
This document defines the scope of the SOC 2 audit, including the Trust Services Criteria (TSC), system boundaries, and exclusions. The scope ensures alignment between business objectives, customer commitments, and auditor expectations.

---

## 2. Trust Services Criteria in Scope
The following TSC categories are included:

- [x] **Security** (Required; common criteria)  
- [ ] **Availability** (System uptime and reliability commitments)  
- [ ] **Confidentiality** (Protection of sensitive, non-personal data)  
- [ ] **Processing Integrity** (Accurate, complete, timely, authorized processing)  
- [ ] **Privacy** (Personal data collection, use, retention, disclosure, disposal)  

> ✅ Select only the criteria relevant to the services being audited.

---

## 3. System Boundaries
The "system" included in the SOC 2 audit consists of:

### Infrastructure
- Cloud providers (e.g., AWS, GCP, Azure)  
- Networking components (VPCs, firewalls, load balancers)  
- Virtual machines / containers supporting production services  

### Software
- Core SaaS product and APIs  
- Supporting services (authentication, monitoring, CI/CD pipeline)  
- Third-party integrations critical to production  

### People
- Employees and contractors with access to in-scope systems  
- Roles: administrators, developers, security engineers, support staff  

### Processes
- User onboarding / offboarding  
- Change management  
- Incident response  
- Vulnerability management  
- Vendor risk management  

### Data
- Customer production data (PII, financial, or sensitive data as applicable)  
- Metadata generated by production systems  
- Excludes test or anonymized datasets unless used in production  

---

## 4. Services Included
The following services/products are explicitly **in scope**:  
- Primary SaaS application (`app.example.com`)  
- Mobile applications (iOS/Android)  
- Customer support portal  
- APIs used by customers for production workloads  

---

## 5. Services Excluded
The following are explicitly **out of scope**:  
- Internal tools not connected to production (e.g., HRIS, internal Slack)  
- Non-production environments (dev, staging, unless used in production)  
- Products or services not yet released  

---

## 6. Audit Type
- **Type I** – Point-in-time assessment of control design *(initial readiness)*  
- **Type II** – Assessment of design and operating effectiveness over time (3–12 months)  

---

## 7. Audit Period
- Type II coverage period: **[Start Date] → [End Date]**  
- Evidence required across the full period (tickets, logs, screenshots, reports)  

---

## 8. Deliverables
The SOC 2 report will include:  
- System description (this scope narrative)  
- Management’s assertion of scope and control design  
- Auditor’s opinion (Type I or II)  
- Detailed test results, exceptions, and auditor observations  

---

## 9. Change Management of Scope
This scope will be reviewed annually or upon:  
- Major changes to system architecture  
- Addition/removal of core services  
- Expansion into new TSC categories  



# Rails Security Features Timeline (2.3 → 8.0)

| **Rails Version** | **Feature** | **Description** | **Security Impact** | **Attack Vector Addressed** | **Reference** |
|-------------------|-------------|-----------------|---------------------|-----------------------------|---------------|
| 2.3 (2009) | CSRF Protection enabled by default | Authenticity tokens required for form submissions. | Prevents CSRF attacks. | Cross-Site Request Forgery (CSRF) | [Rails 2.3 release notes](https://weblog.rubyonrails.org/2009/3/16/rails-2-3-2-final-released) |
| 3.0 (2010) | Auto-escaping HTML in templates | Output in views escaped by default. | Mitigates XSS vulnerabilities. | Cross-Site Scripting (XSS) | [Rails 3.0 release notes](https://guides.rubyonrails.org/3_0_release_notes.html) |
| 3.1 (2011) | `has_secure_password` (bcrypt) | Built-in password hashing/authentication. | Protects stored passwords from compromise. | Password cracking, credential theft | [Rails 3.1 release notes](https://guides.rubyonrails.org/3_1_release_notes.html) |
| 3.1 (2011) | `config.force_ssl` | Forces HTTPS, sets secure cookies. | Ensures encrypted traffic and secure sessions. | Man-in-the-Middle (MITM), session hijacking | [Rails 3.1 release notes](https://guides.rubyonrails.org/3_1_release_notes.html#security) |
| 4.0 (2013) | Strong Parameters | Explicit parameter whitelisting in controllers. | Prevents mass-assignment vulnerabilities. | Mass assignment, privilege escalation | [Rails 4.0 release notes](https://guides.rubyonrails.org/4_0_release_notes.html) |
| 4.0 (2013) | Encrypted Session Cookies | Session cookies encrypted by default. | Prevents tampering and session hijacking. | Cookie tampering, session fixation | [Rails 4.0 guide: Security](https://guides.rubyonrails.org/security.html#session-storage) |
| 4.0 (2013) | Default Security Headers | Sets headers like X-Frame-Options. | Mitigates clickjacking and related browser attacks. | Clickjacking, MIME sniffing | [Rails Security Guide](https://guides.rubyonrails.org/security.html#default-headers) |
| 5.0 (2016) | Per-form CSRF Tokens | Unique CSRF tokens per form. | Strengthens CSRF protection. | CSRF token reuse attacks | [Rails 5.0 release notes](https://guides.rubyonrails.org/5_0_release_notes.html) |
| 5.1 (2017) | Encrypted Secrets | Encrypted `secrets.yml` file support. | Safer storage of sensitive configs. | Secret leakage in source control | [Rails 5.1 release notes](https://guides.rubyonrails.org/5_1_release_notes.html) |
| 5.2 (2018) | Encrypted Credentials | `credentials.yml.enc` + `master.key`. | Secure, centralized secret management. | API key / secret compromise | [Rails 5.2 release notes](https://guides.rubyonrails.org/5_2_release_notes.html#credentials) |
| 5.2 (2018) | Content Security Policy (CSP) DSL | DSL to configure CSP headers. | Defends against XSS, data injection. | Script injection, malicious inline JS | [Rails 5.2 CSP Guide](https://guides.rubyonrails.org/security.html#content-security-policy) |
| 6.0 (2019) | Host Header Filtering | Restricts allowed hostnames. | Prevents Host header poisoning attacks. | Host header injection, cache poisoning | [Rails 6.0 release notes](https://guides.rubyonrails.org/6_0_release_notes.html#host-authorization) |
| 6.0 (2019) | Purpose Metadata for Encrypted Cookies | Adds purpose validation to cookies. | Prevents cross-context misuse of cookies. | Cookie replay or misuse | [Rails 6.0 release notes](https://guides.rubyonrails.org/6_0_release_notes.html#action-dispatch) |
| 6.x (2019+) | Sensitive Parameter Filtering in Logs | Auto-filters secrets (e.g. passwords). | Reduces leakage of sensitive data in logs. | Information disclosure via logs | [Rails Security Guide](https://guides.rubyonrails.org/security.html#logging) |
| 7.0 (2021) | Active Record Encryption | Attribute-level encryption for DB fields. | Protects sensitive data at rest. | Database compromise, insider threat | [Rails 7.0 guide: Active Record Encryption](https://guides.rubyonrails.org/active_record_encryption.html) |
| 8.0 (2024) | Authentication Generator | Scaffolds Users, Sessions, Current models, flows. | Provides a secure baseline for auth. | Insecure custom auth implementations | [Rails 8.0 release notes](https://edgeguides.rubyonrails.org/8_0_release_notes.html#new-authentication-generator) |
| 8.0 (2024) | Built-in bcrypt in User model | User model uses `has_secure_password`. | Ensures password hashing is enforced by default. | Plaintext or weak password storage | [Rails 8.0 auth generator](https://edgeguides.rubyonrails.org/authentication.html) |
| 8.0 (2024) | Session Tracking Metadata | Sessions track IP & user agent. | Helps detect hijacked or anomalous sessions. | Session hijacking, account takeover | [BigBinary blog: Rails 8 auth generator](https://www.bigbinary.com/blog/rails-8-introduces-a-basic-authentication-generator) |
| 8.0 (2024) | Current model (`ActiveSupport::CurrentAttributes`) | Manages per-request state securely. | Prevents insecure global state sharing. | Data leakage across threads/requests | [Rails API Docs: CurrentAttributes](https://api.rubyonrails.org/classes/ActiveSupport/CurrentAttributes.html) |
| 8.0 (2024) | Password Reset Flow | Tokens, mailer, and reset flow generated. | Reduces insecure DIY password reset logic. | Weak or unsafe password reset flows | [Rails 8.0 auth generator](https://edgeguides.rubyonrails.org/authentication.html) |



sekret.info

Sekret.all.find_each { |s| s.content_will_change!; s.save!(validate: false, touch: false) }