-- Demo veri sifirlama: tanim/master verileri korur, hareket ve belge
-- verilerini siler. Kullanim: db-reset container'i veya sqlcmd ile
-- ERP_Demo veritabanina karsi calistirilir.
--
-- KORUNANLAR (ornek): identity.*, account.Accounts, product.*,
-- parameter.*, inventory.Warehouses/WarehouseLocations,
-- accounting.GlAccounts, cashbank.CashAccounts, edocument tanim
-- tablolari, hr tanim tablolari, production tanim tablolari,
-- quality.ControlPlans, maintenance.Machines/SpareParts/Plans,
-- purchasing tedarikci/fiyat sozlesmesi tanimlari, crm.Campaigns,
-- ai.ProviderKeys.
--
-- SILINENLER (ornek): tum belge zinciri (teklif/siparis/irsaliye/
-- fatura/satinalma), stok hareket ve bakiyeleri, muhasebe fişleri,
-- kasa/banka hareketleri, cek/senet, uretim emirleri, kalite
-- kayitlari, planlama ciktilari, AI aksiyon gecmisi, belge
-- numaratorleri ve tum history log tablolari.

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET ARITHABORT ON;

BEGIN TRANSACTION;

-- Tum yabanci anahtar kisitlamalarini kapat (silme sirasi onemsizlesir)
EXEC sp_MSforeachtable 'ALTER TABLE ? NOCHECK CONSTRAINT ALL';

-- Hareket / belge / gecmis tablolari
DECLARE @transactionTables TABLE (SchemaName SYSNAME, TableName SYSNAME);
INSERT INTO @transactionTables (SchemaName, TableName) VALUES
    -- ai
    ('ai','Actions'),
    -- account (cari hareketleri; Accounts tanim olarak kalir)
    ('account','AccountMovements'),
    -- accounting (hesap plani kalir)
    ('accounting','DocumentCounters'),
    ('accounting','JournalEntries'),
    ('accounting','JournalEntryLines'),
    -- cashbank (kasa/banka tanimlari kalir)
    ('cashbank','BankStatementImports'),
    ('cashbank','BankStatementLines'),
    ('cashbank','CashTransactions'),
    ('cashbank','DocumentCounters'),
    -- cheques
    ('cheques','Cheques'),
    ('cheques','DocumentCounters'),
    -- crm (kampanya tanim olarak kalir)
    ('crm','Activities'),
    ('crm','DocumentCounters'),
    ('crm','Leads'),
    ('crm','Opportunities'),
    -- despatch
    ('despatch','Despatches'),
    ('despatch','DespatchLines'),
    ('despatch','DocumentCounters'),
    -- edocument (mukellef/ayar tanimlari kalir)
    ('edocument','Inbox'),
    ('edocument','InboxLines'),
    ('edocument','InvoiceLines'),
    ('edocument','Invoices'),
    ('edocument','Logs'),
    ('edocument','Outbox'),
    ('edocument','Responses'),
    ('edocument','SyncHistory'),
    ('edocument','TaxpayerQueries'),
    -- hr (departman/pozisyon/personel/maas tanimlari kalir)
    ('hr','AttendanceRecords'),
    ('hr','DocumentCounters'),
    ('hr','EmployeePaymentRequests'),
    ('hr','LeaveRequests'),
    ('hr','PayrollRecords'),
    -- identity (sadece oturum tokenlari temizlenir)
    ('identity','RefreshTokens'),
    -- inventory (depo/lokasyon tanimlari kalir)
    ('inventory','DocumentCounters'),
    ('inventory','StockBalances'),
    ('inventory','StockCountLines'),
    ('inventory','StockCounts'),
    ('inventory','StockLots'),
    ('inventory','StockMovements'),
    ('inventory','StockOperations'),
    ('inventory','StockReservations'),
    ('inventory','StockSerials'),
    ('inventory','TransferRequestLines'),
    ('inventory','TransferRequests'),
    -- invoice
    ('invoice','DocumentCounters'),
    ('invoice','InvoiceLines'),
    ('invoice','Invoices'),
    -- maintenance (makine/yedek parca/plan tanimlari kalir)
    ('maintenance','Breakdowns'),
    ('maintenance','DocumentCounters'),
    ('maintenance','OrderParts'),
    ('maintenance','Orders'),
    -- ordering
    ('ordering','DocumentCounters'),
    ('ordering','OrderLines'),
    ('ordering','Orders'),
    -- planning (tum ciktilar hareket sayilir)
    ('planning','CrpDailyLoads'),
    ('planning','CrpLoadLines'),
    ('planning','CrpRuns'),
    ('planning','DemandForecastLines'),
    ('planning','DemandForecasts'),
    ('planning','DocumentCounters'),
    ('planning','MasterProductionSchedules'),
    ('planning','MpsLines'),
    ('planning','MrpRuns'),
    ('planning','Requirements'),
    -- production (is-merkezi/rota/urun-agaci tanimlari kalir)
    ('production','DocumentCounters'),
    ('production','ProductionByProducts'),
    ('production','ProductionMaterialReturns'),
    ('production','ProductionOrderMaterials'),
    ('production','ProductionOrderOperations'),
    ('production','ProductionOrders'),
    ('production','ProductionScraps'),
    -- purchasing (tedarikci/fiyat listesi/cerceve anlasma tanimlari kalir)
    ('purchasing','DocumentCounters'),
    ('purchasing','GoodsReceiptLines'),
    ('purchasing','GoodsReceipts'),
    ('purchasing','PurchaseInvoiceLines'),
    ('purchasing','PurchaseInvoices'),
    ('purchasing','PurchaseOrderLines'),
    ('purchasing','PurchaseOrders'),
    ('purchasing','PurchaseRequestLines'),
    ('purchasing','PurchaseRequests'),
    ('purchasing','RfqLines'),
    ('purchasing','Rfqs'),
    ('purchasing','RfqSupplierQuoteLines'),
    ('purchasing','RfqSupplierQuotes'),
    ('purchasing','SupplierEvaluations'),
    -- quality (kontrol plani tanim olarak kalir)
    ('quality','Capas'),
    ('quality','DocumentCounters'),
    ('quality','InspectionLines'),
    ('quality','Inspections'),
    ('quality','Nonconformances'),
    -- quote
    ('quote','DocumentCounters'),
    ('quote','QuoteLines'),
    ('quote','Quotes');

-- Var olan tablolari tek tek temizle (tablo bazi ortamlarda olmayabilir)
DECLARE @s SYSNAME, @t SYSNAME, @full SYSNAME, @del NVARCHAR(MAX);
DECLARE delcur CURSOR LOCAL FAST_FORWARD FOR
    SELECT SchemaName, TableName FROM @transactionTables;
OPEN delcur;
FETCH NEXT FROM delcur INTO @s, @t;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @full = @s + N'.' + @t;
    IF OBJECT_ID(@full, N'U') IS NOT NULL
    BEGIN
        SET @del = N'DELETE FROM ' + QUOTENAME(@s) + N'.' + QUOTENAME(@t) + N';';
        EXEC(@del);
        PRINT 'Temizlendi: ' + @full;
    END
    FETCH NEXT FROM delcur INTO @s, @t;
END
CLOSE delcur;
DEALLOCATE delcur;

-- history semasi varsa tum log tablolari temizlenir
IF SCHEMA_ID(N'history') IS NOT NULL
BEGIN
    DECLARE hcur CURSOR LOCAL FAST_FORWARD FOR
        SELECT t.name FROM sys.tables t
        JOIN sys.schemas s ON t.schema_id = s.schema_id
        WHERE s.name = N'history';
    DECLARE @ht SYSNAME, @hdel NVARCHAR(MAX);
    OPEN hcur;
    FETCH NEXT FROM hcur INTO @ht;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @hdel = N'DELETE FROM [history].' + QUOTENAME(@ht) + N';';
        EXEC(@hdel);
        FETCH NEXT FROM hcur INTO @ht;
    END
    CLOSE hcur;
    DEALLOCATE hcur;
END

-- Tum yabanci anahtar kisitlamalarini geri ac
EXEC sp_MSforeachtable 'ALTER TABLE ? WITH CHECK CHECK CONSTRAINT ALL';

COMMIT TRANSACTION;

PRINT 'Demo hareket verileri sifirlandi. Tanim verileri korundu.';
