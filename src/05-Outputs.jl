# Included script: Graphics outputs (`05-Outputs.jl`)
# ===================================================
# The following short utility function
# `depict`^[The function `depict` is **exported**.]
# is helpful.
# It displays a figure produced using `Compose` or `Gadfly`,
# and also creates corresponding `PNG` and `PDF` renderings in a sub-directory `image`
# so long as `title` is not empty (NB the empty string _is_ empty!).
"""
This displays a figure produced using `Compose` with `Gadfly`,
and also creates corresponding `PNG` and `PDF` renderings as images
so long as the first argument is not empty (NB the empty string _is_ empty!).
The Boolean `animation` keyword, if set, produces content in `animation` instead
of `figdir`.

# Actions:
* Animations are placed in the subdirectory with name `animdir` (defaulting to `animation`);
* Figures are placed in the subdirectory with name `figdir` (defaulting to `image`).

# Keyword arguments:  
* `animation`: `Boolean` to indicate outputs will go to `animdir`;
* `animdir`: Name of destination directory for animation output;
* `figdir`: Name of destination directory for figure output;
* `imagetype`: Kind of image;
* `strict`: `Boolean` to indicate no duplication of output as `pdf`
"""
function depict(title::String, image::Any; 
                animation::Bool=false,
                animdir="animation", 
                figdir="image", 
                imagetype="png", 
                strict::Bool=false)
      
  if isempty(title)
    return image
  end

  destinationdir = (animation ? animdir : figdir)

  if imagetype == "pdfonly"
    strict     = true
    imagetype  = "pdf"
  end 
  
  if imagetype == "png"
    IMAGE = PNG
  elseif imagetype == "svg"
    IMAGE = SVG
  else
    IMAGE = PDF
  end

  draw(IMAGE("$destinationdir/$title.$imagetype"), image)
  if !(strict || imagetype == "pdf")
    draw(PDF("$destinationdir/$title.pdf"), image)
  end  
  
  return image
end
#
# The further utility function
# `new_figure`^[The function `new_figure` is **exported**.]
# allows assembly of a figure based on a `deepcopy` of a template (`old_figure`)
# followed by insertion of a variable number of `Gadfly` constructs (which
# could include `Guide.annotation`s of `Compose` constructs!).
#
# Here a `deepcopy` is made to avoid over-writing the template with further objects.
"""
This allows assembly of a figure based on a `deepcopy` of a template (`old_figure`)
followed by insertion of a variable number of `Gadfly` constructs (which
could include `Guide.annotation`s of `Compose` constructs!).
"""
function new_figure(template, gadfly_list...; title="")
    figure = deepcopy(template)
    if ! isempty(gadfly_list)
      push!(figure, gadfly_list...)
    end
    if title !== ""
      push!(figure, Guide.title(title))
    end
    return figure
end

