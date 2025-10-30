<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %> 
<%@ page import="java.util.*" %>
<%
    java.util.HashMap<String, String> ticket = (java.util.HashMap<String, String>) request.getAttribute("ticket");
    String method = (String) request.getAttribute("method");

    if (ticket == null) {
        response.sendRedirect("tickets");
        return;
    }

    String ticketId = ticket.get("id") != null ? ticket.get("id") : "N/A";
    String monto = ticket.get("monto") != null ? ticket.get("monto") : "0.00";
    String descripcion = ticket.get("descripcion") != null ? ticket.get("descripcion") : "Servicio técnico";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pago con Yape - TOP TECH</title>
    <style>
        /* 🎨 Paleta base */
        :root {
            --celeste: #5dade2;
            --azul: #2e86c1;
            --negro: #1c1c1c;
            --plomo: #d6d6d6;
            --gris-oscuro: #2f2f2f;
            --blanco: #ffffff;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, var(--negro), var(--gris-oscuro));
            color: var(--blanco);
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 750px;
            margin: 40px auto;
            background-color: #1f1f1f;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 0 25px rgba(0, 0, 0, 0.6);
        }

        .header {
            text-align: center;
            margin-bottom: 25px;
        }

        .header h1 {
            color: var(--celeste);
            margin-bottom: 5px;
            font-size: 28px;
            text-shadow: 0 0 8px rgba(90, 173, 226, 0.7);
        }

        .header p {
            color: var(--plomo);
            font-weight: 300;
        }

        .ticket-info {
            background-color: #292929;
            padding: 15px 20px;
            border-left: 4px solid var(--azul);
            border-radius: 8px;
            margin-bottom: 25px;
        }

        .ticket-info p {
            margin: 5px 0;
            color: var(--plomo);
        }

        .qr-section {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .qr-code img {
            width: 200px;
            border: 3px solid var(--celeste);
            border-radius: 10px;
            padding: 8px;
            background-color: #fff;
        }

        .payment-details {
            background-color: #222;
            padding: 15px;
            border-radius: 10px;
            border: 1px solid var(--azul);
            color: var(--plomo);
            max-width: 300px;
        }

        .phone-number {
            background-color: var(--azul);
            color: white;
            padding: 8px;
            border-radius: 5px;
            margin: 10px 0;
            font-weight: bold;
            font-size: 16px;
        }

        .concepto {
            margin-top: 10px;
            color: var(--celeste);
        }

        .instructions {
            margin-top: 25px;
            background-color: #232323;
            border-radius: 10px;
            padding: 15px 20px;
        }

        .instructions h3 {
            color: var(--celeste);
        }

        .instructions ol {
            padding-left: 20px;
            text-align: left;
        }

        .instructions li {
            margin: 10px 0;
            color: var(--plomo);
        }

        .form-group {
            margin-top: 25px;
            text-align: left;
        }

        .form-group label {
            color: var(--celeste);
            display: block;
            margin-bottom: 8px;
        }

        .form-group input[type="file"] {
            width: 100%;
            padding: 8px;
            background: #292929;
            border: 1px solid var(--azul);
            color: var(--plomo);
            border-radius: 5px;
        }

        .buttons {
            margin-top: 25px;
            text-align: center;
        }

        .btn {
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            margin: 5px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .btn-confirm {
            background-color: var(--azul);
            color: white;
        }

        .btn-confirm:hover {
            background-color: var(--celeste);
            transform: scale(1.05);
        }

        .btn-cancel {
            background-color: #555;
            color: white;
        }

        .btn-cancel:hover {
            background-color: #777;
            transform: scale(1.05);
        }
    </style>
</head>

<body>
    <div class="container">
        <div class="header">
            <div class="yape-logo" style="font-size:40px;">🧾</div>
            <h1>Pago con Yape</h1>
            <p>TOP TECH - Servicio Técnico</p>
        </div>

        <div class="ticket-info">
            <p><strong>Ticket ID:</strong> <%= ticketId %></p>
            <p><strong>Descripción:</strong> <%= descripcion %></p>
            <p><strong>Monto a pagar:</strong> S/ <%= monto %></p>
        </div>

        <form action="pay" method="post" enctype="multipart/form-data">
            <input type="hidden" name="ticketId" value="<%= ticketId %>">
            <input type="hidden" name="method" value="<%= method %>">
            <input type="hidden" name="action" value="confirm">

            <div class="qr-section">
                <div class="qr-code">
                    <img src="assets/images/yape-924045900.png" alt="QR Yape Lesly Esther Matienzo Huamani">
                </div>
                <div class="payment-details">
                    <p><strong>Número Yape para transferencia:</strong></p>
                    <div class="phone-number">📞 924 045 900</div>
                    <p><strong>Nombre:</strong> Lesly Esther Matienzo Huamani</p>
                    <div class="concepto">
                        <strong>Concepto obligatorio:</strong><br>
                        Ticket <%= ticketId %>
                    </div>
                </div>
            </div>

            <div class="instructions">
                <h3>📋 Instrucciones para pagar:</h3>
                <ol>
                    <li><strong>Abre la app de Yape</strong> en tu celular.</li>
                    <li><strong>Escanea el código QR</strong> o busca el número <strong>924 045 900</strong>.</li>
                    <li><strong>Transfiere el monto exacto:</strong> 
                        <strong style="color: #5dade2;">S/ <%= monto %></strong>.
                    </li>
                    <li><strong>Ingresa el concepto:</strong> Ticket <%= ticketId %></li>
                    <li><strong>Confirma la transferencia</strong> y toma screenshot del comprobante.</li>
                </ol>
            </div>

            <div class="form-group">
                <label for="voucher">Subir captura del pago (obligatorio):</label>
                <input type="file" id="voucher" name="voucher" accept="image/*" required>
            </div>

            <div class="buttons">
                <button type="submit" class="btn btn-confirm">✅ Ya pagué con Yape</button>
                <button type="button" onclick="window.history.back()" class="btn btn-cancel">❌ Cancelar</button>
            </div>
        </form>
    </div>

    <script>
        document.querySelector('form').addEventListener('submit', function(e) {
            const voucher = document.getElementById('voucher');
            if (!voucher.value) {
                alert('Por favor sube la captura de tu pago.');
                e.preventDefault();
                return;
            }
            const confirmar = confirm('¿Estás segura de que ya realizaste el pago con Yape y subiste la captura?');
            if (!confirmar) e.preventDefault();
        });
    </script>
</body>
</html>
