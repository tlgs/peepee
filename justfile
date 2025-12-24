rev := 'v0.40.0'
base_dir := '_base'

# Fetch templates and apply patches
[default]
setup:
  mkdir -p {{base_dir}}

  git clone \
    --no-checkout \
    --depth=1 \
    --filter=tree:0 \
    --revision {{rev}} \
    https://github.com/golang/tools \
    _tools
  git -C _tools sparse-checkout set cmd/present
  git -C _tools checkout

  mv _tools/cmd/present/{static,templates} {{base_dir}}

  rm -rf _tools

  patch -d {{base_dir}} -p1 < patches/dir.tmpl.patch
  patch -d {{base_dir}} -p1 < patches/slides.tmpl.patch


# Generate patches from modified .tmpl files
diff:
  @mkdir -p patches

  -diff -u \
    --label a/templates/dir.tmpl \
    --label b/templates/dir.tmpl \
    {{base_dir}}/templates/dir.tmpl dir.tmpl > patches/dir.tmpl.patch

  -diff -u \
    --label a/templates/slides.tmpl \
    --label b/templates/slides.tmpl \
    {{base_dir}}/templates/slides.tmpl slides.tmpl > patches/slides.tmpl.patch

  @echo "Patches generated in patches/"
