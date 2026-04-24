using static System.Console;

public abstract class Game
{
    public void Run()
    {
        Start();

        while(!HaveWinner)
        {
            TakeTurn();
        }

        WriteLine($"Player {WinningPlayer} wins!");
    }

    protected int CurrentPlayer;
    protected readonly int NumberOfPlayers;

    protected Game(int numberOfPlayers)
    {
        NumberOfPlayers = numberOfPlayers;
    }

    protected abstract void Start();
    protected abstract void TakeTurn();
    protected abstract bool HaveWinner{ get; }
    protected abstract int WinningPlayer{ get; }
}

public class Chess : Game
{
    public Chess() : base(2)
    {
    }

    protected override void Start()
    {
        WriteLine($"Starting a game of chess with {NumberOfPlayers} players. ");
    }

    protected override void TakeTurn()
    {
        WriteLine($"Turn {Turn++} taken by player {CurrentPlayer}.");
        CurrentPlayer = (CurrentPlayer + 1) % NumberOfPlayers;
    }

    protected override bool HaveWinner => Turn == MaxTurns;

    protected override int WinningPlayer => CurrentPlayer;
    private int Turn = 1;
    private int MaxTurns = 10;
}

class Demo
{
    static void Main(string[] args)
    {
        var chess = new Chess();
        chess.Run();
    }
}