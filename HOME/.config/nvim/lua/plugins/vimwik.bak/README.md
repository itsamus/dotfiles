# VIMWIKI NOTE

For some fucking annoying reason VIMWIKI is such a pain in the ass to configure.
It starts right away when you download this plugin from the start, because instead of first downloading it and afterwards 
requiring `require('vimwiki).setup()` you'll get and error because it will fail to load the plugin properly.
This is because you need to require the settings prior before downloading. 

To properly configure the settings for easy management... Create the following directory in the nvim folder: /lua/plugins/vimwiki
Create the following files in this directory:

