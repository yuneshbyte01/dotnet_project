using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace Elearn
{
    public partial class Quiz : System.Web.UI.Page
    {
        private static Random rand = new Random();
        private static int guessNumber;

        // Sample MCQ questions
        private static List<(string Question, string[] Options, string Answer)> mcqList = new List<(string, string[], string)>
        {
            ("Which is the largest planet in our solar system?", new string[] { "Earth", "Mars", "Jupiter", "Venus" }, "Jupiter"),
            ("Who is known as the Father of Computers?", new string[] { "Charles Babbage", "Alan Turing", "Bill Gates", "Steve Jobs" }, "Charles Babbage"),
            ("What is the capital of France?", new string[] { "Berlin", "Madrid", "Paris", "London" }, "Paris"),
            ("Which element has the chemical symbol O?", new string[] { "Oxygen", "Gold", "Osmium", "Iron" }, "Oxygen")
        };

        private static int currentQuestionIndex;

        // Score tracking
        private static int correctCount = 0;
        private static int wrongCount = 0;
        private static int totalQuestions = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ResetQuiz();
                LoadMCQ();
                GenerateGuessNumber();
            }
        }

        protected void ddlQuizType_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlMCQ.Visible = ddlQuizType.SelectedValue == "mcq";
            pnlGuess.Visible = ddlQuizType.SelectedValue == "guess";
            pnlResult.Visible = false;
        }

        // ==== MCQ QUIZ ====
        private void LoadMCQ()
        {
            if (totalQuestions >= mcqList.Count)  // no more questions
            {
                btnSubmitMCQ.Enabled = false;
                btnFinishMCQ.Visible = true;
                lblQuestion.Text = "No more questions. Click 'Finish Quiz' to see results.";
                rblOptions.Items.Clear();
                return;
            }

            currentQuestionIndex = rand.Next(mcqList.Count);

            var q = mcqList[currentQuestionIndex];
            lblQuestion.Text = q.Question;
            rblOptions.Items.Clear();
            foreach (var option in q.Options)
            {
                rblOptions.Items.Add(option);
            }
            lblMCQResult.Text = "";
        }

        protected void btnSubmitMCQ_Click(object sender, EventArgs e)
        {
            if (rblOptions.SelectedItem != null)
            {
                totalQuestions++;
                var q = mcqList[currentQuestionIndex];

                if (rblOptions.SelectedItem.Text == q.Answer)
                {
                    correctCount++;
                    lblMCQResult.Text = "✅ Correct!";
                }
                else
                {
                    wrongCount++;
                    lblMCQResult.Text = $"❌ Wrong! Correct Answer: {q.Answer}";
                }

                LoadMCQ();
            }
            else
            {
                lblMCQResult.Text = "Please select an option!";
            }
        }

        protected void btnFinishMCQ_Click(object sender, EventArgs e)
        {
            pnlMCQ.Visible = false;
            pnlResult.Visible = true;

            lblFinalScore.Text = $"✅ Correct: {correctCount}<br/>❌ Wrong: {wrongCount}<br/>📊 Total Attempted: {totalQuestions}";
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }

        private void ResetQuiz()
        {
            correctCount = 0;
            wrongCount = 0;
            totalQuestions = 0;
            btnSubmitMCQ.Enabled = true;
            btnFinishMCQ.Visible = false;
            pnlResult.Visible = false;
        }

        // ==== GUESS GAME ====
        private void GenerateGuessNumber()
        {
            guessNumber = rand.Next(1, 11); // 1-10
        }

        protected void btnGuess_Click(object sender, EventArgs e)
        {
            int userGuess;
            if (int.TryParse(txtGuess.Text, out userGuess))
            {
                if (userGuess == guessNumber)
                {
                    lblGuessResult.Text = "🎉 Correct! New number generated.";
                    GenerateGuessNumber();
                }
                else
                {
                    lblGuessResult.Text = "❌ Wrong! Try again. New number generated.";
                    GenerateGuessNumber();
                }
            }
            else
            {
                lblGuessResult.Text = "Enter a valid number!";
            }

        }
    }
}
