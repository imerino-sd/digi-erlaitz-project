-- ACCESO TEMPORAL – SOLO DURANTE EL SPRINT 2
-- Cualquier usuario con sesión puede leer todo. INSEGURO A PROPÓSITO: en el Sprint 3 se sustituye por políticas por rol.

create policy "TEMPORAL lectura autenticados" on celulas             for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on clientes            for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on productos           for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on operarios           for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on ordenes_produccion  for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on produccion_turnos   for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on alarmas             for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on mantenimientos      for select to authenticated using (true);
create policy "TEMPORAL lectura autenticados" on cambios_programa    for select to authenticated using (true);

-- Escritura temporal para los formularios del Sprint 2
create policy "TEMPORAL escritura autenticados" on produccion_turnos for insert to authenticated with check (true);
create policy "TEMPORAL escritura autenticados" on alarmas           for insert to authenticated with check (true);

-- Para BORRARLAS en el Sprint 3:
-- drop policy "TEMPORAL lectura autenticados" on celulas;
-- drop policy "TEMPORAL lectura autenticados" on clientes;
-- drop policy "TEMPORAL lectura autenticados" on productos;
-- drop policy "TEMPORAL lectura autenticados" on operarios;
-- drop policy "TEMPORAL lectura autenticados" on ordenes_produccion;
-- drop policy "TEMPORAL lectura autenticados" on produccion_turnos;
-- drop policy "TEMPORAL lectura autenticados" on alarmas;
-- drop policy "TEMPORAL lectura autenticados" on mantenimientos;
-- drop policy "TEMPORAL lectura autenticados" on cambios_programa;
-- drop policy "TEMPORAL escritura autenticados" on produccion_turnos;
-- drop policy "TEMPORAL escritura autenticados" on alarmas;
