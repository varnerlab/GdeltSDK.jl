# =============================================================================
# GdeltSDK | the docstrings, for the tests
# =============================================================================
# The tests check what the docstrings of the endpoint models say.
# docstring_text(...) reads a docstring on every version of Julia that the
# package supports.
# =============================================================================

"""
    docstring_text(model::Type) -> String

The docstring of `model`, or an empty text when `model` has none. The text
comes from the docstrings that GdeltSDK keeps, because `Docs.doc` has no
methods on Julia 1.13 until the REPL standard library is loaded.
"""
function docstring_text(model::Type)::String

    # find the docstrings that GdeltSDK keeps under the name of the model -
    binding = Docs.Binding(GdeltSDK, nameof(model));
    documented = Docs.meta(GdeltSDK);
    if (haskey(documented, binding) == false)
        return "";
    end

    # join the parts of each docstring into one text -
    text = "";
    for (signature, docstring) ∈ documented[binding].docs
        text = text * join(string.(docstring.text));
    end

    return text;
end
