# peepee

De-branded templates for go's `present` tool.
Removes google analytics, go branding, and the auto "thank you" slide.

## Usage

```bash
just setup                          # fetch and patch templates
cp -r _base ~/slides                # copy to your slides directory
cd ~/slides && present -base _base
```
