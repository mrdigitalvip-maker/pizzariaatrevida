# Atrevida 2.5 — operação e relatórios

Continua o projeto e banco existentes. Não altera PINs, preços, checkout, impressão ou links privados.

## Publicação web

- Favoritos no dispositivo; carrinho, preços e fechamento usam as funções existentes.
- Layout responsivo, atalhos de status e gráfico dos últimos sete dias.
- CSV semanal sem dados pessoais. Valores entregues não são apresentados como caixa recebido.
- Entregador protegido contra duplo clique em atualização de status.

## Financeiro mensal — pronto no código, publicação do backend pendente

O conector Sites devolveu 404 ao solicitar a credencial de escrita do projeto `appgprj_6ac401dab9fc8191b47f38027933ad3d`. O frontend Vercel ainda utiliza o backend existente. Não migrar nem criar outro banco para contornar este bloqueio.

Depois de restaurar acesso ao mesmo projeto:
1. Aplicar `drizzle/0007_cashbook.sql` no D1 existente pelo fluxo de migração do projeto.
2. Publicar o backend com `server/finance.js` e a chamada em `server/api.js`.
3. Validar `/api/staff/finance` com admin, lançamento em centavos, repetição idempotente e estorno.
4. A interface mensal se apresenta apenas se a API autorizada responder. Não usa localStorage como caixa compartilhado.

Recebimentos incluem pedidos pagos com `paymentReceivedAt` explícito. Pagamentos sem data são sinalizados como não alocados. Saídas/entradas manuais têm histórico preservado por estorno. Saldo não é lucro contábil. Usar a data de Brasília/Bahia.

## Testes

`node tests/finance25.mjs`
`node tests/pin-production-contract.mjs`
`node tests/checkout-handoff.mjs`
`node tests/local-print-navigation.mjs`
`node tests/receipt-print.mjs`
`node tests/menu-update.mjs`
`node scripts/build-vercel.mjs`

Nenhum pedido real de cliente deve ser alterado para testar a publicação.
