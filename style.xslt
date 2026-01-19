<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <!-- 
        This XSLT stylesheet transforms an XML CD catalog into an HTML table.
    -->
    <xsl:template match="/"> <!--This line matches the root element of the XML document. 
        "/" is the root node.-->
        <html> 
            <body>
                <h2>My CD Collection</h2>
                <table border="1">
                    <tr bgcolor="#9acd32"> <!-- tr is table row -->
                        <th style="text-align:left">Title</th> <!-- th is table header -->
                        <th style="text-align:left">Artist</th> 
                    </tr>
                    <xsl:for-each select="catalog/cd"> <!-- Once structure is known, we can loop through it.
                            The prefix xsl is used to access XSLT elements and functions. -->
                        <tr>
                            <td><xsl:value-of select="title"/></td> <!-- xsl:value-of is used to extract the value of a selected node. -->
                            <td><xsl:value-of select="artist"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template> <!-- xsl:template defines a template that matches specific nodes in the XML document. -->
</xsl:stylesheet> <!-- xsl:stylesheet is the root element of an XSLT document and defines the version and namespace for XSLT. -->

