import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class LogViewerPage extends StatefulWidget {
  const LogViewerPage({super.key});

  @override
  State<LogViewerPage> createState() => _LogViewerPageState();
}

class _LogViewerPageState extends State<LogViewerPage> {
  List<String> logs = [];
  String selectedLevel = 'TODOS';
  String searchQuery = '';
  bool isLoading = false;

  final List<String> levels = [
    'TODOS',
    'INFO',
    'WARN',
    'ERROR',
    'TRACE',
    'DEBUG',
  ];

  @override
  void initState() {
    super.initState();
    _loadMockLogs();
  }

  Future<void> _loadMockLogs() async {
    setState(() => isLoading = true);
    final mockLogs = await fetchLogsMock();
    setState(() {
      logs = mockLogs;
      isLoading = false;
    });
  }

  Future<void> fetchLogs() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(Uri.parse('http://localhost:8080/logs'));
      if (response.statusCode == 200) {
        setState(() {
          logs = List<String>.from(json.decode(response.body));
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load logs: $e')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<List<String>> fetchLogsMock() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      "2025-08-10 08:15:22.123 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 101 enviado com sucesso.",
      "2025-08-10 08:16:10.456 [main] ERROR br.gov.ebserh.aghu2rac - Falha na conexão com o servidor RNDS.",
      "2025-08-10 09:20:00.789 [main] WARN  br.gov.ebserh.aghu2rac - Duplicate bundle 102 - discarding.",
      "2025-08-10 09:25:00.000 [main] TRACE br.gov.ebserh.aghu2rac - Iniciando validação de dados do bundle 103.",
      "2025-08-10 10:30:15.234 [main] DEBUG br.gov.ebserh.aghu2rac - Verificando integridade do payload 104.",
      "2025-08-10 11:45:33.567 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 105 enviado com sucesso.",
      "2025-08-10 12:00:12.890 [main] ERROR br.gov.ebserh.aghu2rac - Timeout na comunicação com API externa.",
      "2025-08-10 13:10:45.123 [main] WARN  br.gov.ebserh.aghu2rac - Tentativa de reenvio do bundle 106 falhou.",
      "2025-08-11 07:30:22.456 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 107 enviado com sucesso.",
      "2025-08-11 08:15:10.789 [main] TRACE br.gov.ebserh.aghu2rac - Processando resposta do servidor para bundle 108.",
      "2025-08-11 09:20:00.234 [main] DEBUG br.gov.ebserh.aghu2rac - Cache de autenticação atualizado.",
      "2025-08-11 10:25:15.567 [main] ERROR br.gov.ebserh.aghu2rac - Formato de dados inválido no bundle 109.",
      "2025-08-11 11:30:33.890 [main] WARN  br.gov.ebserh.aghu2rac - Latência alta detectada na rede.",
      "2025-08-11 12:45:12.123 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 110 enviado com sucesso.",
      "2025-08-11 13:50:45.456 [main] TRACE br.gov.ebserh.aghu2rac - Salvando log de transação para auditoria.",
      "2025-08-12 07:00:22.789 [main] DEBUG br.gov.ebserh.aghu2rac - Configuração de proxy atualizada.",
      "2025-08-12 08:15:10.234 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 111 enviado com sucesso.",
      "2025-08-12 09:20:00.567 [main] ERROR br.gov.ebserh.aghu2rac - Erro de autenticação no servidor RNDS.",
      "2025-08-12 10:25:15.890 [main] WARN  br.gov.ebserh.aghu2rac - Duplicate bundle 112 - discarding.",
      "2025-08-12 11:30:33.123 [main] TRACE br.gov.ebserh.aghu2rac - Detalhes do trace para bundle 113.",
      "2025-08-12 12:45:12.456 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 114 enviado com sucesso.",
      "2025-08-12 13:50:45.789 [main] DEBUG br.gov.ebserh.aghu2rac - Verificando estado da conexão com banco de dados.",
      "2025-08-12 15:30:22.123 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 123 enviado com sucesso.",
      "2025-08-12 15:31:10.456 [main] ERROR br.gov.ebserh.aghu2rac - Erro exemplo.",
      "2025-08-13 09:45:00.789 [main] WARN  br.gov.ebserh.aghu2rac - Duplicate bundle 456 - discarding.",
      "2025-08-13 10:00:00.000 [main] TRACE br.gov.ebserh.aghu2rac - Detalhes do trace para debugging.",
      "2025-08-13 11:15:22.234 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 115 enviado com sucesso.",
      "2025-08-13 12:20:10.567 [main] ERROR br.gov.ebserh.aghu2rac - Falha ao processar resposta HTTP 500.",
      "2025-08-13 13:25:00.890 [main] WARN  br.gov.ebserh.aghu2rac - Memória do servidor próxima ao limite.",
      "2025-08-13 14:30:15.123 [main] TRACE br.gov.ebserh.aghu2rac - Iniciando sincronização de dados.",
      "2025-08-13 15:45:33.456 [main] DEBUG br.gov.ebserh.aghu2rac - Atualizando schema do banco de dados.",
      "2025-08-14 08:00:12.789 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 116 enviado com sucesso.",
      "2025-08-14 09:15:45.234 [main] ERROR br.gov.ebserh.aghu2rac - Erro de validação no bundle 117.",
      "2025-08-14 10:20:22.567 [main] WARN  br.gov.ebserh.aghu2rac - Tentativa de reenvio do bundle 118 falhou.",
      "2025-08-14 11:25:10.890 [main] TRACE br.gov.ebserh.aghu2rac - Processando metadados do bundle 119.",
      "2025-08-14 12:30:00.123 [main] DEBUG br.gov.ebserh.aghu2rac - Limpando cache de sessões expiradas.",
      "2025-08-14 13:45:15.456 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 120 enviado com sucesso.",
      "2025-08-15 07:50:33.789 [main] ERROR br.gov.ebserh.aghu2rac - Servidor RNDS offline.",
      "2025-08-15 08:55:12.234 [main] WARN  br.gov.ebserh.aghu2rac - Alta latência detectada na API.",
      "2025-08-15 10:00:45.567 [main] TRACE br.gov.ebserh.aghu2rac - Verificando integridade do bundle 121.",
      "2025-08-15 11:05:22.890 [main] DEBUG br.gov.ebserh.aghu2rac - Atualizando token de autenticação.",
      "2025-08-15 12:10:10.123 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 122 enviado com sucesso.",
      "2025-08-15 13:15:00.456 [main] ERROR br.gov.ebserh.aghu2rac - Falha na serialização do bundle 123.",
      "2025-08-16 08:20:15.789 [main] WARN  br.gov.ebserh.aghu2rac - Duplicate bundle 124 - discarding.",
      "2025-08-16 09:25:33.234 [main] TRACE br.gov.ebserh.aghu2rac - Finalizando transação para bundle 125.",
      "2025-08-16 10:30:12.567 [main] DEBUG br.gov.ebserh.aghu2rac - Verificando logs de auditoria.",
      "2025-08-16 11:35:45.890 [main] INFO  br.gov.ebserh.aghu2rac - RNDS_SUCCESS | bundle 126 enviado com sucesso.",
      "2025-08-16 12:40:22.123 [main] ERROR br.gov.ebserh.aghu2rac - Erro de timeout na API RNDS.",
      "2025-08-16 13:45:10.456 [main] WARN  br.gov.ebserh.aghu2rac - Recursos do servidor em sobrecarga.",
      "2025-08-17 08:50:00.789 [main] TRACE br.gov.ebserh.aghu2rac - Iniciando backup de logs.",
    ];
  }

  Color _getColor(String log) {
    if (log.contains('ERROR')) return Colors.redAccent;
    if (log.contains('WARN')) return Colors.orangeAccent;
    if (log.contains('INFO')) return Colors.blueAccent;
    if (log.contains('TRACE') || log.contains('DEBUG')) return Colors.grey;
    return Colors.greenAccent;
  }

  String _extractDate(String log) {
    return log.length >= 10 ? log.substring(0, 10) : 'Desconhecida';
  }

  Map<String, int> _getLogStats(List<String> logs) {
    final stats = {'INFO': 0, 'WARN': 0, 'ERROR': 0, 'TRACE': 0, 'DEBUG': 0};
    for (var log in logs) {
      for (var level in levels.skip(1)) {
        if (log.contains(level)) stats[level] = (stats[level] ?? 0) + 1;
      }
    }
    return stats;
  }

  @override
  Widget build(BuildContext context) {
    final filteredLogs = logs.where((log) {
      final matchesLevel =
          selectedLevel == 'TODOS' || log.contains(selectedLevel);
      final matchesSearch =
          searchQuery.isEmpty ||
          log.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesLevel && matchesSearch;
    }).toList();

    final groupedLogs = groupBy(filteredLogs, (log) => _extractDate(log));
    final logStats = _getLogStats(
      logs,
    ); // Use full logs for stats, not filteredLogs

    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.black87,
        title: const Text(
          'Monitor de Logs Conector RNDS',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadMockLogs,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return CustomScrollView(
            slivers: [
              // Dashboard Header with Stats
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Card(
                    color: Colors.grey[850],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20.0,
                        horizontal: 16.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Painel',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 16,
                            runSpacing: 12,
                            children: logStats.entries.map((entry) {
                              return Chip(
                                label: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      entry.key,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white70,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${entry.value}',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: _getColor(entry.key),
                                      ),
                                    ),
                                  ],
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 40,
                                  horizontal: 40,
                                ),
                                backgroundColor: Colors.grey[900],
                                side: BorderSide(
                                  color: _getColor(entry.key),
                                  width: 2,
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Filters
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: levels.map((level) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: ChoiceChip(
                            label: Text(
                              level,
                              style: const TextStyle(color: Colors.white),
                            ),
                            selected: selectedLevel == level,
                            selectedColor: _getColor(level),
                            backgroundColor: Colors.grey[800],
                            onSelected: (selected) {
                              setState(() => selectedLevel = level);
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),

              // Search Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    top: 10,
                    bottom: 40,
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Buscar nos logs...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.white70,
                      ),
                      filled: true,
                      fillColor: Colors.grey[800],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      labelStyle: const TextStyle(color: Colors.white70),
                    ),
                    style: const TextStyle(color: Colors.white),
                    onChanged: (value) {
                      setState(() => searchQuery = value);
                    },
                  ),
                ),
              ),

              // Logs
              isLoading
                  ? const SliverToBoxAdapter(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Colors.blueAccent,
                        ),
                      ),
                    )
                  : SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final date = groupedLogs.keys.toList()[index];
                        final entries = groupedLogs[date] ?? [];

                        return Card(
                          color: Colors.grey[850],
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ExpansionTile(
                            title: Text(
                              date,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            collapsedBackgroundColor: Colors.transparent,
                            backgroundColor: Colors.transparent,
                            children: entries.map((log) {
                              return ListTile(
                                title: Text(
                                  log,
                                  style: TextStyle(
                                    color: _getColor(log),
                                    fontSize: constraints.maxWidth > 600
                                        ? 16
                                        : 14,
                                  ),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.copy,
                                    color: Colors.white70,
                                  ),
                                  onPressed: () {
                                    Clipboard.setData(ClipboardData(text: log));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Log copiado com sucesso!',
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      }, childCount: groupedLogs.keys.length),
                    ),
            ],
          );
        },
      ),
    );
  }
}
