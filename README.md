# Example site for hugo-theme-gallery with exif data shown

This demo makes use of the wonderfull `hugo-theme-gallery` plugin.
It has an extra layout template which shows the Exif data.

* [https://github.com/nicokaiser/hugo-theme-gallery.git](https://github.com/nicokaiser/hugo-theme-gallery.git)


The following fragment is added to `gallery.html`.
It allows the use of XMP metadata.

~~~~
   {{ with $image.Meta }}
     {{ warnf "with Meta" }}
     {{ warnf "meta %s" $image.Meta }}
     {{ warnf "meta.exif %s" $image.Meta.Exif }}
     {{ warnf "meta.xmp %s" $image.Meta.XMP }}
     {{ $date = .Date }}
     {{ warnf "with date %s" $date }}
     {{ with .XMP.Caption }}
       {{ warnf "with XMP.Caption" }}
       {{/* Title from .XMP.Caption */}}
       {{ $title = . }}
     {{ end }}
   {{ end }}
~~~~

This fragment works only with Hugo `v1.60.1`.

In the future Hugo recommands the use of `$image.Meta` instead of `$image.Exif`.


## Installation

~~~~
# Install Hugo module
hugo mod get
~~~~

