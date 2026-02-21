FROM frappe/erpnext:v15

USER frappe
WORKDIR /home/frappe/frappe-bench

# Add extra apps (best-effort). Remove any you don't want.
RUN bench get-app --branch version-15 hrms https://github.com/frappe/hrms || true
RUN bench get-app payments https://github.com/frappe/payments || true
RUN bench get-app crm https://github.com/frappe/crm || true
RUN bench get-app helpdesk https://github.com/frappe/helpdesk || true
RUN bench get-app insights https://github.com/frappe/insights || true
RUN bench get-app wiki https://github.com/frappe/wiki || true
RUN bench get-app lms https://github.com/frappe/lms || true
RUN bench get-app drive https://github.com/frappe/drive || true
RUN bench get-app builder https://github.com/frappe/builder || true
