#PLAYBOOK_OPTIONS=-K -D --ask-vault-pass
PLAYBOOK_OPTIONS=-K -D 
#PLAYBOOK_OPTIONS=-D -K
PLAYBOOK_PATH="playbooks"
PLAYBOOK_PATH="playbooks"
PLAYBOOK_SITE=gallix.yml

# When ready and tested, can add --force in a new dependforcetarget
DEPEND_CLEAN=ansible-galaxy install -r requirements.yml -v --keep-scm-meta
DEPEND_DIRTY=echo "$${i%%.git}: this role is dirty and we can't force update without losing data. Commit your changes and retry make depend."

ping:
	ansible all -m ping

date:
	ansible all -m command -a "date"

kern:
	ansible all -m command -a "uname -a"

update:
	ansible-playbook -D -K $(PLAYBOOK_PATH)/update.yml

upgrade:
	ansible-playbook -D -K $(PLAYBOOK_PATH)/upgrade.yml

clean:
	find . -iname "*~" -exec rm {} \;

#####
depend:
	$(DEPEND_CLEAN)
	for i in roles/*/.git; do cd "$${i%%.git}"; git diff --quiet; if [ $$? -eq 1 ] ; then $(DEPEND_DIRTY); else echo -n "$${i%%.git}: "; git pull --rebase; fi; cd $$OLDPWD; done

#####
check:
	ansible-playbook $(PLAYBOOK_OPTIONS) $(PLAYBOOK_PATH)/$(PLAYBOOK_SITE) -C

syntax:
	ansible-playbook --syntax-check $(PLAYBOOK_PATH)/$(PLAYBOOK_SITE)

site:
	ansible-playbook $(PLAYBOOK_OPTIONS) site.yml

gallix:
	ansible-playbook $(PLAYBOOK_OPTIONS) playbooks/gallix.yml

test:
	ansible-playbook -D $(PLAYBOOK_PATH)/test.yml

list:
	ansible-playbook --list-tasks -D  $(PLAYBOOK_PATH)/$(PLAYBOOK_SITE)
