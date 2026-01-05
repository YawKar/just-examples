# Full manual can be found here: https://just.systems/

# private recipes don't show up in `just --list`! but they can still be called like `just default` in case of this default recipe
[private]
default:
    @echo "The first recipe in justfile is used as the default"
    @echo "Oftenly it's used to list all recipes"
    @echo
    @just --list --unsorted

recipe_with_3_steps:
    # 1. each `recipe` consists of 0 to N `steps`
    # 2. each line is a single `step` (except when you use ' \' at the end of the line, then it makes multi-line step which is still executed as a single-line script)
    # 3. this recipe has 3 `step`s

silence:
    @echo "@ sign before `step` prevents `just` from printing out this command (not its output!)"
    echo "this step will be printed before executed"

# recipes can have required parameters
greet name:
    @echo "Hello, {{ name }}" # {{ name }} syntax

# try "dog" or other
if-condition animal="cat":
    echo "{{ if animal == "cat" { "meow" } else if animal == "dog" { "bark" } else { error("Unknown animal!") } }}"
    # see that `error("Unknown animal!")` call? you can use it to halt just execution with error message

# recipes can have default parameter values as well as multiple-line steps
greet2 name language="ru":
    @case {{ language }} in \
      "ru") \
        echo "Привет, {{ name }}" \
        ;; \
      "en") \
        echo "Hello, {{ name }}" \
        ;; \
      *) \
        echo "Unknown language: {{ language }}" \
        exit 1 \
        ;; \
    esac
    @# the whole thing above is a single step

# recipes can even have variadic arguments
create-files +FILES:
    touch {{ FILES }}

delete-files *FILES:
    rm {{ FILES }}

# private recipes don't show up in `just --list`! remember
[private]
welcome_message language:
    @echo "{{ if language == "ru" { "Добро пожаловать в клуб!" } else if language == "en" { "Welcome to the club!" } else { error("Unknown language") } }}"

# you can call other recipes in two ways, here's the first one
full_greet name language: (greet2 name language) (welcome_message language)
    @# this way's more concise

# you can call other recipes in two ways, here's the second one
full_greet2 name language:
    @(just greet2 {{ name }} {{ language }})
    @(just welcome_message {{ name }} {{ language }})
    @# this way gives more power to use script commands

# you can declare global variables to use across all commands

some_global_variable := "42"

answer_to_life:
    @echo "{{ some_global_variable }}"

heretics:
    @echo "$(( {{ some_global_variable }} * 2))"

# you can get values from environment variables (can be used in CI)
# many CI platforms run your CI pipeline jobs with additional environment variables such as "CI"

runtime := env("CI", "local")

# you can also make some environment variable required by omitting the default value
# required_var := env ("REQUIRED_VARIABLE") # uncomment it to see the error

runtime:
    @echo "{{ runtime }}"
