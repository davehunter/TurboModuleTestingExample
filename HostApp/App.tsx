/**
 * Sample React Native App
 * https://github.com/facebook/react-native
 *
 * @format
 */

import { StatusBar, StyleSheet, Text, useColorScheme, View } from 'react-native';
import {
  SafeAreaProvider,
  useSafeAreaInsets,
} from 'react-native-safe-area-context';
import { useEffect, useState } from 'react';
import RTNTestableModule from 'rtn-testable-module';

function App() {
  const isDarkMode = useColorScheme() === 'dark';

  return (
    <SafeAreaProvider>
      <StatusBar barStyle={isDarkMode ? 'light-content' : 'dark-content'} />
      <AppContent />
    </SafeAreaProvider>
  );
}

function AppContent() {
  const safeAreaInsets = useSafeAreaInsets();
  const [concatResult, setConcatResult] = useState<string>('');

  useEffect(() => {
    const result = RTNTestableModule.concat([1, 2, 3, 4], ' • ');
    setConcatResult(result);
  }, []);

  return (
    <View style={styles.container}>
      <View style={[styles.card, { paddingTop: safeAreaInsets.top }]}> 
        <Text style={styles.title}>RTNTestableModule</Text>
        <Text style={styles.label}>concat([1, 2, 3, 4], ' • ')</Text>
        <Text style={styles.result}>{concatResult}</Text>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: '#0B0B0F',
  },
  card: {
    padding: 24,
    borderRadius: 16,
    backgroundColor: '#17171F',
    borderWidth: 1,
    borderColor: '#2A2A38',
    minWidth: 280,
  },
  title: {
    fontSize: 20,
    fontWeight: '700',
    color: '#FFFFFF',
    marginBottom: 8,
  },
  label: {
    fontSize: 14,
    color: '#B0B0C3',
    marginBottom: 12,
  },
  result: {
    fontSize: 18,
    fontWeight: '600',
    color: '#7DD3FC',
  },
});

export default App;
