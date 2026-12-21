<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html"/>
  <xsl:variable name="w">
    <xsl:apply-templates select="/r/n" mode="num"/>
    <xsl:apply-templates select="document('second.xml')/r/n" mode="num"/>
  </xsl:variable>
  <xsl:variable name="v">
    <xsl:apply-templates select="document('third.xml')/r/n" mode="num"/>
    <xsl:variable name="keep" select="'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'"/>
    <xsl:value-of select="$keep"/>
  </xsl:variable>
  <xsl:template match="n" mode="num">
    <xsl:number level="single" count="never | n[@id = '2'][boolean($v)]"/>
  </xsl:template>
  <xsl:template match="/">
    <html><body><p id="out">DONE:<xsl:value-of select="$w"/></p></body></html>
  </xsl:template>
</xsl:stylesheet>