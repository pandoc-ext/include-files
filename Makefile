DIFF ?= diff --strip-trailing-cr -u
PANDOC ?= pandoc

test: sample.md file-a.md file-b.md file-c.md file-f.md include-files.lua \
      subdir/relative-source.md expected-relative.plain
	@$(PANDOC) --lua-filter=include-files.lua --to=native $< \
	    | $(DIFF) expected.native -
	@$(PANDOC) --lua-filter=include-files.lua --to=native "$(CURDIR)/$<" \
	    | $(DIFF) expected.native -
	@$(PANDOC) --lua-filter=include-files.lua -M include-auto --to=native $< \
	    | $(DIFF) expected-auto.native -
	@$(PANDOC) --lua-filter=include-files.lua --to=native - < $< \
	    | $(DIFF) expected.native -
	@$(PANDOC) --lua-filter=include-files.lua --to=plain \
	    subdir/relative-source.md | $(DIFF) expected-relative.plain -

expected.native: sample.md file-a.md file-b.md file-c.md include-files.lua
	$(PANDOC) --lua-filter=include-files.lua --output $@ $<

expected-auto.native: sample.md file-a.md file-b.md file-c.md include-files.lua
	$(PANDOC) --lua-filter=include-files.lua -M include-auto --output $@ $<

.PHONY: test
