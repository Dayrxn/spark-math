# SPARK MATH — Documento maestro

**Eslogan:** Think. Discover. Master.
**Stack:** Flutter 3.27+ / Dart 3 · Riverpod · GoRouter · Firebase (Auth, Firestore; Functions desde la entrega 6)
**Enfoque:** Matemáticas IB (AA primero, AI después). Presupuesto cero.

## 1. Visión
Universo matemático interactivo y gamificado con identidad propia (mascota NOVA, paleta azul noche/celeste).
Principios: datos mínimos, sin presión psicológica, sin rankings obligatorios, sin pagos reales, contenido verificable.

## 2. Arquitectura
Feature-first, tres capas por feature: `domain` (modelos, contratos), `data` (Firebase), `presentation` (UI, providers).
- Estado: Riverpod. Navegación: GoRouter con `redirect` según sesión.
- Firebase se inicializa en `main`; si falla, `FirebaseStatus.unavailable` activa `UnavailableAuthRepository` (nunca se simula un registro).
- Recompensas (XP, monedas, logros) SOLO las escribe el servidor (Cloud Functions). El cliente no puede modificarlas (ver reglas).

## 3. Estructura
lib/core/{theme,layout,utils,firebase,router,widgets}
lib/features/{auth,nova,shell,home,profile,shared}/{domain,data,presentation}
Futuros: onboarding, gamification, academy, exercises, challenges, lab, review, ai, social.

## 4. Esquema Firestore (v2)  [reemplaza la sección 4]
users/{uid}: displayName, createdAt, onboardingCompleted(bool), xp(0), level(1), coins(0), currentStreak(0),
             program ('aa'|'ai', opcional), courseLevel ('sl'|'hl', opcional), dailyGoalMinutes (5|10|15|20, opcional)
  - Creación: solo el dueño, con xp=0, level=1, coins=0, currentStreak=0.
  - Actualización cliente: solo displayName, onboardingCompleted, program, courseLevel, dailyGoalMinutes (con valores validados).
  - xp, level, coins y currentStreak: solo servidor.
  - Subcolecciones: lectura del dueño, escritura solo servidor. content/{...}: lectura autenticados.
Datos guardados y motivo: nombre (personalizar), correo (solo en Auth), preferencias de curso (adaptar contenido), progreso (funcionalidad).

## 5. Dependencias
flutter_riverpod, go_router, firebase_core, firebase_auth, cloud_firestore

## 6. Roadmap de entregas (39)
FASE 1 Fundación · FASE 2 Cuentas
 1. Fundación, diseño, NOVA, UI y lógica de auth ✔
 2. Perfil en Firestore + onboarding ✔
 3. Avatar/personalización base, tutorial, ajustes de cuenta (nombre, contraseña, eliminación segura)
 4. Reglas estrictas con emulador + tests de reglas + base offline
FASE 3 Gamificación
 5. XP, niveles y ledger de transacciones
 6. Cloud Functions de validación de recompensas
 7. Rachas y calendario (zona horaria)
 8. Misiones diarias/semanales
 9. Monedas, inventario y tienda cosmética
10. Logros (rarezas, progreso)
11. Eventos
FASE 4 Experiencia principal
12. Home dinámico con datos reales
13. Mapa/universo de navegación original
14. Recomendaciones, continuar aprendiendo, notificaciones internas
FASE 5 Academy
15. Modelo de contenido + cargador (assets JSON/Firestore)
16. AA: Números y álgebra
17. AA: Funciones
18. AA: Geometría y trigonometría
19. AA: Estadística y probabilidad
20. AA: Cálculo
21. Estructura AI
22. Lector de lecciones (fórmulas, ejemplos, resumen)
FASE 6 Motor de ejercicios
23. Núcleo + selección múltiple, V/F, numérico
24. Álgebra + completar
25. Relacionar, ordenar, identificar errores
26. Gráficos y problemas contextualizados
27. Puntuación, pistas, feedback, historial
FASE 7 Retos
28. Desafíos diarios/semanales/especiales
FASE 8 Math Lab
29. Graficador y transformaciones
30. Estadística y probabilidad
31. Geometría, vectores, simulaciones
FASE 9 Inteligencia educativa
32. Diagnóstico, temas débiles, repaso, repetición espaciada (reglas, no IA)
FASE 10 Spark AI
33. Backend seguro (Cloud Function como proxy) + límites
34. UI del tutor socrático + disponibilidad
FASE 11 Perfil
35. Estadísticas, actividad, historial, preferencias
FASE 12 Social
36. Amigos, grupos, retos, rankings voluntarios, privacidad
FASE 13 Calidad
37. Tests de integración + accesibilidad
38. Offline + rendimiento
39. Build y lanzamiento

## 7. Estado  [reemplaza la sección 7]
Completado: entregas 1 y 2 (perfil Firestore, onboarding, protección por onboarding, edición de preferencias).
Próxima: entrega 3 (avatar/personalización base, tutorial, ajustes de cuenta).
Problemas conocidos: NOVA provisional; borrado de cuenta/datos pendiente; avisos de valueOrNull (Riverpod) por limpiar.


## 8. Instalación y ejecución
flutter pub get · flutterfire configure · flutter run -d chrome

## 9. Pruebas
flutter analyze · flutter test (validators). Pendiente: widgets, integración, reglas.
