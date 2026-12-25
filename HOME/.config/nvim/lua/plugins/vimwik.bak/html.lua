return {
    path_html = vim.env.HOME .. "/Wiki/html",
    -- auto_export = 1 is to automaticly generate a html file for a saved wiki.
    -- auto_export = 1,

    -- Each template could look like: >
    --     <html>
    --     <head>
    --         <link rel="Stylesheet" type="text/css" href="%root_path%style.css" />
    --         <title>%title%</title>
    --         <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    --     </head>
    --     <body>
    --         <div class="content">
    --         %content%
    --         </div>
    --         <p><small>Page created on %date%</small></p>
    --     </body>
    --     </html>
    --
    -- where
    --   `%title%` is replaced by a wiki page name or by a |vimwiki-title|
    --   `%date%` is replaced with the current date or by |vimwiki-date|
    --   `%root_path%` is replaced by a count of ../ for pages buried in subdirs:
    --     if you have wikilink [[dir1/dir2/dir3/my page in a subdir]] then
    --     `%root_path%` is replaced by '../../../'.
    --   `%wiki_path%` Path to current wiki-file.` The file path to the current wiki
    --     file. For example, if you are on page a/b.wiki %wiki-path% contains
    --     "a/b.wiki". Mostly useful if you want to link the to raw wiki page from
    --     the rendered version.
    --
    --   `%content%` is replaced by a wiki file content.
    --
    --
    -- The default template will be applied to all wiki pages unless a page specifies
    -- a template. Consider you have wiki page named 'Maxim.wiki' and you want apply
    -- 'person.html' template to it. Just add: >
    --  %template person
    -- to that page.
    template_path = vim.env.HOME .. "/Templates/Wiki",
    template_default = "default",
    template_ext = ".html",
    --         Description~
    -- The full path to a user-provided script that converts a wiki page to HTML.
    -- Vimwiki calls the provided |vimwiki-option-custom_wiki2html| script from the
    -- command-line, using |:!| invocation.
    --
    -- The following arguments, in this order, are passed to the script:
    --
    -- 1. force : [0/1] overwrite an existing file
    -- 2. syntax : the syntax chosen for this wiki
    -- 3. extension : the file extension for this wiki
    -- 4. output_dir : the full path of the output directory
    -- 5. input_file : the full path of the wiki page
    -- 6. css_file : the full path of the css file for this wiki
    -- 7. template_path : the full path to the wiki's templates
    -- 8. template_default : the default template name
    -- 9. template_ext : the extension of template files
    -- 10. root_path : a count of ../ for pages buried in subdirs
    --     For example, if you have wikilink [[dir1/dir2/dir3/my page in a subdir]]
    --     then this argument is '../../../'.
    -- 11. custom_args : custom arguments that will be passed to the conversion
    --     (can be defined in g:vimwiki_list as 'custom_wiki2html_args' parameter,
    --     see |vimwiki-option-custom_wiki2html_args|)
    --     script.
    --
    -- Options 7-11 are experimental and may change in the future.  If any of these
    -- parameters is empty, a hyphen "-" is passed to the script in its place.
    --
    -- For an example and further instructions, refer to the following script:
    --
    --   $VIMHOME/autoload/vimwiki/customwiki2html.sh
    --
    -- An alternative converter was developed by Jason6Anderson, and can
    -- be located at https://github.com/vimwiki-backup/vimwiki/issues/384
    --
    -- To use the internal wiki2html converter, use an empty string (the default).
    custom_wiki2html = vim.env.HOME .. "/Documents/scripts/vimwiki2html.sh",
    -- custom_wiki2html_args = "--citeproc",

    css_name = "style.css",

    template_date_format = "%Y-%m-%d",

    yaml_metadata_block = {
        { "^---$", "^\\%(---\\|\\.\\.\\$" },
        },
    },
}
