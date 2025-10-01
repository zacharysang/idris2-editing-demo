module Idris2_editing_demo

test : String
test = "Hello from Idris2!"

{-
Hello! This is a tutorial to guide you on editing Idris2 code.

This is targeted at folks who are new to Idris2 and covers basics of the language in a way that is intertwined with editing via the idris2 language server.

Additionally, this leverages in particular the emacs lsp client to leverage the idris2 language server

Reference docs:

- Idris2 : https://idris2.readthedocs.io/en/latest/tutorial/introduction.html
- idris2-lsp : https://github.com/idris-community/idris2-lsp
- emacs lsp-mode : https://github.com/emacs-lsp/lsp-mode

Opening questions:

# What is Idris2?

Idris2 is a functional programming language. It is general-purpose and so intended for overall application development. However, Idris2's unique selling point is additionally offering 'dependent types'. Dependent types allow values and relationships between values to be expressed at the type level, which enables us to translate runtime states into compile-time errors.

There are other languages supporting dependent types (docs : https://en.wikipedia.org/wiki/Dependent_type), but Idris is closest aligned with practical general-purpose development (as opposed to theorem-proving)

# Language-server?

The language server protocol (docs : https://microsoft.github.io/language-server-protocol/) is a protocol used by IDEs to standardize the editing functionality exposed by a language across editing clients. With a language server, a given lanuage can be edited in any client that supports this protocol (vs. requiring a custom language implementation per editor)

Idris does have its own ide protocol (docs : https://idris2.readthedocs.io/en/latest/implementation/ide-protocol.html), and this is usable via idris-mode (docs : https://github.com/idris-hackers/idris-mode). But this is an implementation for Idris(1) rather than for Idris2. This tutorial prefers to invest in the more popular LSP standard, predicting this will be more likely to see future development.

# Emacs? Why not a different editor? Especially in the browser??

The goal of this package is robust, durable, simplicity. Emacs is not simple in the sense that it is foreign to many (not listed on 2024 Stack Overflow Developer Survey other than a write-in : https://survey.stackoverflow.co/2025/technology#1-dev-id-es). However, I have found that it is simple for a few reasons:
- built for editing anywhere => having very few platform-specific UI primitive dependencies (ie: no dropdowns, no windowing, no popovers, just buffers), emacs has a very low barrier to be supported on a given system
  - means that new system does not require swapping off of emacs
  - means that the know-how of using emacs is broadly usable across platforms (because of its simplicity I would go further to say this lends a level future-proofness of these skills that other editors dependent on platform UI primitives cannot provide)
- highly customizable (especially with the help of AI-assistants for idiomatic lisp-based emacs config) => learning is assisted as customizations can create shortcuts or alternatives to otherwise unintuitive functionality
- bindings are contained to 'major modes' which are per-language => complexity of functionality is contained to the mode (/ language / file type) that is being edited

In terms of emacs in the browser via Gotty, the goal of this project is to support tinkering with Idris2 with rich interactive editing support as broadly as possible. Supporting editing via a web-browser seemed like a good bet compared to other platform-specific options. I anticipate this will have some strange interactions in terms of keybindings (particularly following SLIME standard for emacs editing), but this will stay the course for now and customize as needed.

Additionally, to hedge on this risk, supporting headless emacs server and factoring out any overrides will be a consideration to this project.

-}

{-
#  Prereqs : Emacs Orientation

Before beginning the Idris2-specific things. Please be sure to brush up on Emacs by learning basic operations like:
- keybindings (C-x C-s, C-g, C-a, C-e, C-x C-c, etc.)
- basic operations to open files, close them, save them
- undo/ redo
- copy/ paste
- exiting emacs
- etc.

To do this, I recommend spending sometime in the built-in TUTORIAL : https://github.com/emacs-mirror/emacs/blob/master/etc/tutorials/TUTORIAL

There is also the guided tour : https://www.gnu.org/software/emacs/tour/

-}

{-

# Starting with Idris2

Okay, let us start with a basic 

-}
