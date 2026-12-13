// Entry file. Called by build.sh with:  --input book=books/<folder>
#import "/templates/interior.typ": *
#let folder = "/" + sys.inputs.book
#let meta = yaml(folder + "/metadata.yaml")
#show: book.with(meta: meta)
#include (folder + "/body.typ")
