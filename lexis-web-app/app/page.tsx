"use client";

// import React from "react";
import {
  Card,
  CardHeader,
  CardFooter,
  Button,
  Avatar,
  Chip,
  Separator,
  ProgressBar,
} from "@heroui/react";

export default function DashboardPage() {
  return (
    <div className="flex min-h-screen bg-content1/50 text-foreground">
      {/* 1. SIDEBAR (Navegación Lateral Izquierda) */}
      <aside className="w-64 border-r border-divider bg-background p-6 hidden md:flex flex-col justify-between">
        <div className="space-y-6">
          <div className="flex items-center gap-2 px-2">
            <span className="text-2xl font-bold bg-gradient-to-r from-primary to-secondary bg-clip-text text-transparent">
              lexis-web
            </span>
            <Chip size="sm" variant="primary" color="accent">
              v1.0
            </Chip>
          </div>

          <nav className="space-y-2">
            <Button
              variant="primary"
              className="w-full justify-start text-medium font-semibold"
            >
              📚 Aprender
            </Button>
            <Button
              variant="primary"
              className="w-full justify-start text-medium text-default-500 hover:text-foreground"
            >
              🎴 Flashcards
            </Button>
            <Button
              variant="primary"
              className="w-full justify-start text-medium text-default-500 hover:text-foreground"
            >
              📊 Estadísticas
            </Button>
            <Button
              variant="primary"
              className="w-full justify-start text-medium text-default-500 hover:text-foreground"
            >
              ⚙️ Configuración
            </Button>
          </nav>
        </div>

        {/* Perfil del Usuario al fondo del Sidebar */}
        <div className="flex items-center gap-3 border-t border-divider pt-4">
          <Avatar
            // src="https://images.unsplash.com/photo-1534528741775-53994a69daeb"

            size="md"
            // isBordered
            color="default"
          />
          <div className="flex flex-col">
            <p className="text-sm font-semibold">Estudiante</p>
            <p className="text-xs text-default-400">Nivel Intermedio</p>
          </div>
        </div>
      </aside>

      {/* CONTENEDOR PRINCIPAL */}
      <main className="flex-1 flex flex-col lg:flex-row">
        {/* 2. CONTENIDO CENTRAL (Lecciones y Módulos) */}
        <section className="flex-1 p-6 md:p-8 space-y-8">
          {/* Tarjeta de Bienvenida / Estado */}
          <Card className="bg-gradient-to-br from-primary-500 to-secondary-600 text-white shadow-lg">
            <Card.Header>
              <Card.Title>¡Hola de nuevo! 👋</Card.Title>
              <Card.Description></Card.Description>
            </Card.Header>
            Tu racha está a salvo hoy. Continúa practicando para dominar tus
            nuevas palabras en inglés.
            <Button
              size="lg"
              className="bg-white text-primary font-bold shadow-md hover:scale-105 transition-transform"
            >
              Continuar Lección
            </Button>
          </Card>

          {/* Sección de Módulos */}
          <div className="space-y-4">
            <h2 className="text-xl font-bold px-1">
              Tus Módulos de Aprendizaje
            </h2>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              {/* Tarjeta Módulo 1 */}
              <Card className="hover:border-primary border border-transparent transition-all">
                <CardHeader className="flex gap-3 p-4">
                  <div className="text-3xl p-2 bg-primary-50 rounded-xl">
                    🗣️
                  </div>
                  <div className="flex flex-col text-left">
                    <p className="text-md font-bold">Conversación Cotidiana</p>
                    <p className="text-small text-default-500">
                      Sección 3 • Expresiones comunes
                    </p>
                  </div>
                </CardHeader>
                <Card.Description className="px-4 py-2">
                  <ProgressBar
                    size="sm"
                    value={65}
                    color="default"
                    className="max-w-md"
                  />
                </Card.Description>
                <CardFooter className="justify-between p-4 text-small text-default-400">
                  <span>65% completado</span>
                  <span className="font-semibold text-primary">Repasar →</span>
                </CardFooter>
              </Card>

              {/* Tarjeta Módulo 2 */}
              <Card className="hover:border-secondary border border-transparent transition-all">
                <CardHeader className="flex gap-3 p-4">
                  <div className="text-3xl p-2 bg-secondary-50 rounded-xl">
                    💼
                  </div>
                  <div className="flex flex-col text-left">
                    <p className="text-md font-bold">Inglés para el Trabajo</p>
                    <p className="text-small text-default-500">
                      Sección 1 • Entrevistas de IT
                    </p>
                  </div>
                </CardHeader>
                <Card.Description className="px-4 py-2">
                  <ProgressBar
                    size="sm"
                    value={20}
                    color="default"
                    className="max-w-md"
                  />
                </Card.Description>
                <CardFooter className="justify-between p-4 text-small text-default-400">
                  <span>20% completado</span>
                  <span className="font-semibold text-secondary">
                    Empezar →
                  </span>
                </CardFooter>
              </Card>
            </div>
          </div>
        </section>

        {/* 3. PANEL DE ESTADO DERECHO (Progreso Diario y Metas) */}
        <aside className="w-full lg:w-80 border-t lg:border-t-0 lg:border-l border-divider bg-background/50 p-6 md:p-8 space-y-6">
          <h3 className="text-lg font-bold">Meta Diaria</h3>

          <Card variant="default" className="bg-content2">
            <Card.Description className="p-4 space-y-4">
              <div className="flex justify-between items-center">
                <span className="text-sm font-medium text-default-600">
                  Experiencia diaria
                </span>
                <span className="text-sm font-bold text-success">
                  30 / 50 XP
                </span>
              </div>
              <Separator orientation="horizontal" />
              <div className="flex gap-2 items-center text-xs text-default-500">
                <span>🔥 5 días de racha seguidos</span>
              </div>
            </Card.Description>
          </Card>

          <Separator
            orientation="horizontal"
            render={(props) => <div {...props} data-custom="foo" />}
          />

          <div className="space-y-3">
            <h4 className="text-sm font-semibold text-default-500">
              Desafíos Activos
            </h4>
            <div className="space-y-2">
              <div className="flex items-center justify-between p-2 rounded-lg bg-content1 text-xs">
                <span>Aprende 10 palabras nuevas</span>
                <Chip size="sm" color="warning" variant="primary">
                  1/10
                </Chip>
              </div>
              <div className="flex items-center justify-between p-2 rounded-lg bg-content1 text-xs">
                <span>Completa 2 prácticas perfectas</span>
                <Chip size="sm" color="success" variant="primary">
                  Listo
                </Chip>
              </div>
            </div>
          </div>
        </aside>
      </main>
    </div>
  );
}
