<#-- Westyx Nexus - Execute Actions (invitation) -->
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Set up your Nexus account</title>
</head>
<body style="margin:0;padding:0;background-color:#f0f2f5;font-family:Inter,-apple-system,BlinkMacSystemFont,'Segoe UI',Arial,sans-serif;">
<table width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f0f2f5;padding:32px 16px;">
  <tr><td align="center">
    <table width="560" cellpadding="0" cellspacing="0" border="0" style="max-width:560px;width:100%;">
      <tr><td style="background-color:#00c8df;height:4px;border-radius:8px 8px 0 0;font-size:0;line-height:0;">&nbsp;</td></tr>
      <tr>
        <td style="background-color:#ffffff;border:1px solid #e2e8f0;border-top:0;border-radius:0 0 8px 8px;padding:28px 32px 24px;">
          <table width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-bottom:28px;">
            <tr><td>
              <div style="color:#0f172a;font-size:16px;letter-spacing:4px;font-weight:700;font-family:'Courier New',Courier,monospace;text-transform:uppercase;">WESTYX</div>
            </td></tr>
          </table>
          <h1 style="margin:0 0 12px;font-size:22px;font-weight:700;color:#0f172a;line-height:1.3;">You've been invited to Nexus</h1>
          <p style="margin:0 0 6px;font-size:15px;color:#475569;line-height:1.7;">
            Someone invited you to access the Nexus Admin Console. Click the button below to set up your account.
          </p>
          <p style="margin:0 0 28px;font-size:13px;color:#94a3b8;font-family:Arial,sans-serif;">
            This link expires in <strong style="color:#64748b;">${linkExpirationFormatter(linkExpiration)}</strong>.
          </p>
          <table cellpadding="0" cellspacing="0" border="0" style="margin-bottom:24px;">
            <tr><td style="background-color:#00c8df;border-radius:7px;">
              <a href="${link}" style="display:block;padding:13px 28px;color:#0a0a14;font-size:12px;font-weight:700;text-decoration:none;letter-spacing:1px;font-family:'Courier New',Courier,monospace;text-transform:uppercase;white-space:nowrap;">Set up my account &rarr;</a>
            </td></tr>
          </table>
          <p style="margin:0 0 28px;font-size:12px;color:#94a3b8;font-family:Arial,sans-serif;">
            Button not working? <a href="${link}" style="color:#0891b2;text-decoration:underline;">Click here to set up your account</a>
          </p>
          <table width="100%" cellpadding="0" cellspacing="0" border="0"><tr><td style="border-top:1px solid #f1f5f9;padding-top:16px;">
            <p style="margin:0;font-size:11px;color:#cbd5e1;font-family:Arial,sans-serif;">Westyx Nexus &nbsp;&middot;&nbsp; If you weren't expecting this invitation, you can ignore this email.</p>
          </td></tr></table>
        </td>
      </tr>
    </table>
  </td></tr>
</table>
</body>
</html>
