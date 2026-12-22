<xsl:stylesheet version="1.0"
 xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8"/>

  <xsl:key name="teacher" match="teacher" use="."/>
  <xsl:key name="topic" match="keyword" use="."/>

  <xsl:template match="/">
    <html><body>
      <h1>Наши курсы</h1>

      <h3>Курсы Борисова И.О.</h3>
      <ul>
        <xsl:for-each select="key('teacher','Борисов И.О.')/../../title">
          <li><xsl:value-of select="."/></li>
        </xsl:for-each>
      </ul>

      <h3>Курсы по XML</h3>
      <ul>
        <xsl:for-each select="key('topic','XML')/../../title">
          <li><xsl:value-of select="."/></li>
        </xsl:for-each>
      </ul>

      <h3>Курсы Борисова И.О. с темой XSLT</h3>
      <ul>
        <xsl:for-each
          select="key('teacher','Борисов И.О.')[../../keywords/keyword='XSLT']/../../title">
          <li><xsl:value-of select="."/></li>
        </xsl:for-each>
      </ul>
    </body></html>
  </xsl:template>

</xsl:stylesheet>