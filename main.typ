#import "notes.typ": *
#import "functions.typ": *

#set page(paper: "us-letter", margin: (x: 1.15in, y: 1in), numbering: "i")
#set math.mat(delim: "[")
#show: book

// Front matter (roman page numbers)
#note-outline()
#notation-index()

// Body (arabic page numbers from 1, running heads)
#set page(numbering: "1", header: nav-header, footer: nav-footer)
#counter(page).update(1)

#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "ch4.typ"
#include "ch5.typ"
#include "ch6.typ"
