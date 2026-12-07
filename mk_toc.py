#!/usr/bin/python

# Create table of contents
#   https://www.reddit.com/r/github/comments/13vd809/in_a_readmemd_file_is_it_possible_to_have_a_table/

f = open("README.md")

for l in f.readlines():
    l = l.strip()
    if l[:2] == "##":
        x = " ".join(l.split()[1:])
        y = x.lower().replace("-", " ").replace(" ", "-")
        y = y.replace("(", "").replace(")", "").replace(",", "")
        n = len(l.split()[0])
        print(4 * (n - 2) * " " + "* [%s](#%s)" % (x, y))

